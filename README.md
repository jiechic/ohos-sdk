# ohos-sdk

mise/vfox plugin for HarmonyOS/OpenHarmony Command Line Tools.

The plugin reads ErBWs/ohos-sdk releases, downloads the platform-specific assets, concatenates them, verifies SHA-256, extracts the archive, and exports OHOS_SDK_ROOT and PATH.

Use:

    [tools]
    "vfox:jiechic/ohos-sdk" = "6.1.1.280"

    mise ls-remote "vfox:jiechic/ohos-sdk"
    mise install
    ohpm --version
    hvigorw --version
