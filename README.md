# crmeeting-sdk-spm

会议 SDK 的 Swift Package Manager 分发仓库。仓库内只有包清单，二进制以 XCFramework 形式随每个版本的 Release 发布。

| 项目 | 说明 |
| --- | --- |
| 模块名 | `CRMeetingSDK` |
| 语言 | Objective-C，可在 Swift 工程中直接使用 |
| 支持架构 | 真机 `arm64`，模拟器 `arm64` / `x86_64` |
| 最低系统 | iOS 11.0 |
| 许可证 | MIT |

## Requirements

- Xcode 15.0 及以上
- iOS 11.0 及以上
- Swift 5.9 及以上

## Installation

### Swift Package Manager

在 Xcode 中打开 `File > Add Package Dependencies…`，输入仓库地址：

```
https://github.com/crbase/crmeeting-sdk-spm.git
```

`Dependency Rule` 选择 `Up to Next Major Version`，添加时勾选产品 `CRMeetingSDK`。

也可以在 `Package.swift` 中声明：

```swift
dependencies: [
    .package(url: "https://github.com/crbase/crmeeting-sdk-spm.git", from: "2.5.9")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "CRMeetingSDK", package: "crmeeting-sdk-spm")
        ]
    )
]
```

## Usage

Objective-C：

```objc
#import <CRMeetingSDK/CRMeetingSDK.h>
```

Swift：

```swift
import CRMeetingSDK
```

接口说明见 `CRMeetingSDK.framework/Headers` 目录下的头文件，`CRMeetingSDK.h` 为汇总头，其余按模块拆分。

## 集成说明

该库为动态库，使用 Swift Package Manager 集成时 Xcode 会自动完成嵌入与签名，无需手动设置 `Embed & Sign`。

界面所需的图片、nib、资源包及隐私清单已一并打包在 XCFramework 内，随 framework 嵌入，无需额外把资源文件拖进工程。

## License

MIT，详见 [LICENSE](LICENSE)。
