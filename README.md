# Ads-CN

Ads-CN iOS SDK for Swift Package Manager.

## Integration

The Swift Package Manager is a tool for managing the distribution of Swift code. It’s integrated with the Swift build system to automate the process of downloading, compiling, and linking dependencies.

To integrate the Ads-CN SDK into your project using Swift Package Manager, please refer to [SPM integration documentation](https://developer.apple.com/documentation/xcode/adding-package-dependencies-to-your-app). And remember to enable the `-ObjC` flag in Xcode: select Build Settings, search for Other Linker Flags and add `-ObjC`.

## Version

Published versions use tags in the `x.x.x` format. When selecting **Up to Next Major Version** or **Up to Next Minor Version** in Xcode, use `7.9.6` as the minimum version so Swift Package Manager can resolve the available releases. For example:

- Up to Next Major Version: `7.9.6..<8.0.0`
- Up to Next Minor Version: `7.9.6..<7.10.0`

See the repository's [available tags](https://github.com/volcengine/Ads-CN/tags) for published versions.
