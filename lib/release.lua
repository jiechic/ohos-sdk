local json = require("json")
local http = require("http")
local file = require("file")
local cmd = require("cmd")
local archiver = require("archiver")

local M = {}
M.owner = "ErBWs"
M.repository = "ohos-sdk"
M.release_api = "https://api.github.com/repos/" .. M.owner .. "/" .. M.repository .. "/releases"

local function platform()
    local os_name = RUNTIME.osType
    local arch = RUNTIME.archType
    if os_name == "darwin" and arch == "arm64" then return "mac-arm64", "zip" end
    if os_name == "darwin" and arch == "amd64" then return "mac-amd64", "zip" end
    if os_name == "linux" and arch == "amd64" then return "linux-amd64", "tar.gz" end
    if os_name == "windows" and arch == "amd64" then return "windows-amd64", "zip" end
    error("Unsupported OHOS SDK platform: " .. tostring(os_name) .. "-" .. tostring(arch))
end

function M.asset(version)
    local target, format = platform()
    local base = "https://github.com/" .. M.owner .. "/" .. M.repository .. "/releases/download/" .. version .. "/ohos-sdk-" .. target
    return { part_a = base .. "." .. format .. ".aa", part_b = base .. "." .. format .. ".ab", checksum = base .. "." .. format .. ".sha256", archive_name = "ohos-sdk-" .. target .. "." .. format }
end

function M.versions()
    local response = http.get({ url = M.release_api, headers = { ["Accept"] = "application/vnd.github+json" } })
    if response.status_code ~= 200 then error("GitHub Releases returned HTTP " .. response.status_code) end
    local releases = json.decode(response.body)
    local versions = {}
    for _, release in ipairs(releases) do
        if release.draft ~= true and release.prerelease ~= true then table.insert(versions, { version = release.tag_name, created_at = release.published_at }) end
    end
    return versions
end

function M.sha256(path)
    local program = RUNTIME.osType == "windows" and 'certutil -hashfile "' .. path .. '" SHA256' or 'sha256sum "' .. path .. '" | awk "{print $1}"'
    local digest = cmd.exec(program):match("([a-fA-F0-9][a-fA-F0-9]+)")
    if not digest then error("Could not calculate SHA-256 for " .. path) end
    return digest:lower()
end

function M.expected_sha256(path)
    local digest = file.read(path):match("([a-fA-F0-9][a-fA-F0-9]+)")
    if not digest then error("Checksum file has no SHA-256: " .. path) end
    return digest:lower()
end

function M.install(version, destination, cache)
    local asset = M.asset(version)
    local cache_dir = cache or destination
    if RUNTIME.osType == "windows" then
        cmd.exec('mkdir "' .. cache_dir .. '"')
    else
        cmd.exec('mkdir -p "' .. cache_dir .. '"')
    end
    local a, b = file.join_path(cache_dir, "sdk.aa"), file.join_path(cache_dir, "sdk.ab")
    local sum, archive = file.join_path(cache_dir, "sdk.sha256"), file.join_path(cache_dir, asset.archive_name)
    http.download_file({ url = asset.part_a, headers = { ["Accept"] = "application/octet-stream" } }, a)
    http.download_file({ url = asset.part_b, headers = { ["Accept"] = "application/octet-stream" } }, b)
    http.download_file({ url = asset.checksum, headers = { ["Accept"] = "application/octet-stream" } }, sum)
    if RUNTIME.osType == "windows" then cmd.exec('cmd /c copy /b "' .. a .. '" + "' .. b .. '" "' .. archive .. '"') else cmd.exec('cat "' .. a .. '" "' .. b .. '" > "' .. archive .. '"') end
    local actual, expected = M.sha256(archive), M.expected_sha256(sum)
    if actual ~= expected then error("OHOS SDK SHA-256 mismatch") end
    archiver.decompress(archive, destination, { strip_components = 1 })
end

function M.path_value(root)
    local separator = RUNTIME.osType == "windows" and ";" or ":"
    return table.concat({ file.join_path(root, "command-line-tools/bin"), file.join_path(root, "command-line-tools/sdk/default/openharmony/toolchains"), file.join_path(root, "command-line-tools/sdk/default/openharmony/native/build-tools") }, separator)
end

return M
