local release = require("release")
function PLUGIN:EnvKeys(ctx) return { { key = "OHOS_SDK_ROOT", value = ctx.path }, { key = "PATH", value = release.path_value(ctx.path) } } end
