# ArkTSAlgorithm —— ArkTS 基础算法示例

> HarmonyOS / ArkTS 练习工程 · Bundle 名：`com.example.arktsalgorithm`
> 工程源码基于华为官方 Codelab 示例「使用 ArkTS 语言编写简单算法」，英文原始说明见 [README_EN.md](README_EN.md)。

## 一、这个工程是做什么的

一个页面 + 5 个按钮的算法练习 Demo。点击按钮后用**自定义弹窗（CustomDialog）**完成"输入参数 → 计算 → 展示结果"的完整交互，用来练习 ArkTS 基础语法、组件封装与弹窗控制。

| 功能 | 交互方式 | 算法说明 |
| --- | --- | --- |
| 打印 1000 以内的水仙花数 | 点击按钮，弹窗直接列出结果 | 三位数各位数字立方和等于自身，如 153 = 1³+5³+3³ |
| 九九乘法表 | 点击按钮，弹窗提示"请到日志查看" | 双层循环拼接字符串，通过 `Logger` 输出到 Log 面板 |
| 判断回文字符串 | 弹窗内输入字符串 → 点击判断 → 弹窗提示结果 | 正序与倒序比较 |
| 字符串反转 | 弹窗内输入字符串 → 点击反转 → 弹窗显示结果 | 逐字符逆序拼接 |
| 判断闰年 | 弹窗内输入年份 → 点击判断 → 弹窗提示结果 | 能被 4 整除且不能被 100 整除，或能被 400 整除 |

## 二、用途

- **入门练手**：了解一个最小可运行的 HarmonyOS 工程由哪些文件组成（`AppScope` / `entry` / `module.json5` / `main_pages.json`）。
- **弹窗交互模板**：5 个弹窗都遵循「自定义 `@CustomDialog` 组件 + `CustomDialogController` 管理生命周期 + 回调回传结果」的写法，可直接抄到自己项目里做确认框、输入框。
- **算法与 UI 分离示例**：所有计算逻辑集中在 `Method.ets`，UI 只负责取值和展示，方便单独测试算法。

## 三、目录结构

```
ArkTSAlgorithm/
├── AppScope/
│   ├── app.json5                             # 应用级配置（bundleName、版本、图标）
│   └── resources/base/                       # 应用图标与名称
├── entry/src/main/
│   ├── ets/
│   │   ├── common/
│   │   │   ├── constants/Constants.ets       # 常量（按钮文案、弹窗尺寸等）
│   │   │   └── utils/
│   │   │       ├── CommonUtils.ets           # 弹窗工具类
│   │   │       ├── Logger.ets                # 日志封装（九九乘法表输出用）
│   │   │       └── Method.ets                # 算法工具类（5 个算法实现）
│   │   ├── entryability/EntryAbility.ets     # 应用入口 Ability，加载首页
│   │   ├── entrybackupability/               # 备份恢复扩展 Ability
│   │   ├── pages/Index.ets                   # 唯一界面：按钮列表 + 弹窗调度
│   │   └── view/
│   │       ├── DaffodilsNumberCustomDialog.ets      # 水仙花数弹窗
│   │       ├── MultiplicationTableCustomDialog.ets  # 九九乘法表弹窗
│   │       ├── IsPalindromicStringCustomDialog.ets  # 回文判断弹窗
│   │       ├── StringReversalCustomDialog.ets       # 字符串反转弹窗
│   │       └── IsLeapYearCustomDialog.ets           # 闰年判断弹窗
│   ├── module.json5                          # 模块配置、页面入口声明
│   └── resources/                            # 字符串、颜色、图标（含中英文资源）
├── screenshots/device/                       # 运行效果截图
├── build-profile.json5                       # 编译配置（SDK 版本、产物类型）
├── hvigorfile.ts                             # 构建脚本入口
└── oh-package.json5                          # 依赖声明
```

## 四、怎么跑起来

1. DevEco Studio 6.0.0 及以上 → `File` → `Open` → 选择本目录（`ArkTSAlgorithm`）。
2. 等待 `ohpm install` 与 Sync 完成（仓库未提交 `oh_modules/`）。
3. 运行配置选 `entry`，设备选 Phone 模拟器或真机，点 `Run`。
4. 依次点击 5 个按钮验证弹窗；「九九乘法表」需打开底部 `Log` 面板查看输出。

## 五、环境要求

| 项目 | 版本 |
| --- | --- |
| DevEco Studio | 6.0.0 Release 及以上 |
| HarmonyOS SDK | 6.0.0 Release 及以上 |
| HarmonyOS 系统 | 5.0.5 Release 及以上 |
| 设备 | 华为手机 / 手机模拟器 |

## 六、笔记

- 弹窗用 `@CustomDialog` 装饰器声明组件，父页面通过 `CustomDialogController({ builder: ... })` 持有并 `open()`；关闭时记得回传结果给父页面的 `@State`。
- `@Builder` 用来在组件内部复用一小段 UI（如弹窗里的标题行），比抽独立组件更轻量。
- 算法实现没有做异常输入处理（如输入非数字年份），属于练习代码风格，实际项目需补校验。
