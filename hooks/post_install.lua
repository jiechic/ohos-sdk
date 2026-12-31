local release = require("release")
function PLUGIN:PostInstall(ctx) release.install(ctx.runtimeVersion, ctx.rootPath, RUNTIME.cacheDirPath) end
