# ohos-sdk

mise/vfox plugin for HarmonyOS/OpenHarmony Command Line Tools.

## Source and attribution

This repository contains the mise/vfox installation plugin maintained by
`jiechic`. The OHOS SDK archives and release metadata are downloaded from the
upstream release mirror:

- Upstream SDK repository: [ErBWs/ohos-sdk](https://github.com/ErBWs/ohos-sdk)
- Plugin repository: [jiechic/ohos-sdk](https://github.com/jiechic/ohos-sdk)

The plugin does not claim ownership of the SDK archives. It only automates
platform selection, `.aa`/`.ab` concatenation, SHA-256 verification, extraction,
and environment setup.

Thanks to [ErBWs](https://github.com/ErBWs) for publishing the cross-platform
OHOS SDK release archives that this plugin consumes.

## What it does

The plugin reads the ErBWs/ohos-sdk releases, downloads the platform-specific
assets, concatenates them, verifies SHA-256, extracts the archive, and exports
OHOS_SDK_ROOT and PATH.

## Version source

The available versions come from the upstream release list:

https://github.com/ErBWs/ohos-sdk/releases

The plugin does not maintain a second SDK version list. Running
`mise ls-remote vfox:jiechic/ohos-sdk` queries that release list and shows all
non-draft, non-prerelease releases returned by GitHub.

For each selected version, the platform asset is selected as follows:

| Platform | Release assets |
| --- | --- |
| Linux x86_64 | `ohos-sdk-linux-amd64.tar.gz.aa` and `.ab` |
| macOS ARM64 | `ohos-sdk-mac-arm64.zip.aa` and `.ab` |
| macOS Intel | `ohos-sdk-mac-amd64.zip.aa` and `.ab` |
| Windows x86_64 | `ohos-sdk-windows-amd64.zip.aa` and `.ab` |

The two parts are concatenated, checked against the matching `.sha256` asset,
and then extracted. The plugin adds these directories to PATH after install:

- command-line-tools/bin
- command-line-tools/sdk/default/openharmony/toolchains
- command-line-tools/sdk/default/openharmony/native/build-tools

Use:

    [tools]
    "vfox:jiechic/ohos-sdk" = "6.1.1.280"

    mise ls-remote "vfox:jiechic/ohos-sdk"
    mise install
    ohpm --version
    hvigorw --version

The plugin source is declared separately in a project only when the project
must install it automatically on a clean machine:

    [plugins]
    "vfox:jiechic/ohos-sdk" = "https://github.com/jiechic/ohos-sdk#4d74e71f07b166d615764963b7a24516e8539217"

The tools entry selects the OHOS SDK version. The plugins entry pins the Git
revision containing the installer logic; it is not an SDK repository or an
official mise registry entry.
