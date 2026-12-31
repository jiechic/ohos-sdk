local release = require("release")
function PLUGIN:PostInstall(ctx) release.install(ctx.version, ctx.path, RUNTIME.cacheDirPath) end
