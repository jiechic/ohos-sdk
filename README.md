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

Use:

    [tools]
    ohos-sdk = "6.1.1.280"

    [plugins]
    ohos-sdk = "https://github.com/jiechic/ohos-sdk#dc29a47c339aaf375b841e45303ebaede2a36243"

    mise ls-remote "vfox:jiechic/ohos-sdk"
    mise install
    ohpm --version
    hvigorw --version
