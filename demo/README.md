# demo —— 课程配套示例包（8 个 zip）

> 2025-10-28 下载的《移动终端软件开发》课程随堂示例原始压缩包，保持未解压状态存档。
> 其中 2 个与仓库内的独立工程同源，其余 6 个是课程递进式的示例（页面与数据 → 生命周期 → 数据持久化）。

## 一、包清单

| 压缩包 | 大小 | 解压后目录 | 讲的是什么 | 关键页面 |
| --- | --- | --- | --- | --- |
| `3Login.zip` | 11.3 MB | `Login/` | 登录 + 底部 Tab 的完整页面流转，即仓库根目录 [`Login`](../Login/README.md) 工程的原始包（代码完全一致） | `LoginPage.ets`、`MainPage.ets` |
| `4.1ToDoList.zip` | 1.5 MB | `ToDoList/` | 待办清单页：`ForEach` 渲染任务列表 + `ToDoItem` 子组件 + `DataModel` 提供数据 | `ToDoListPage.ets`、`view/ToDoItem.ets`、`viewmodel/DataModel.ets` |
| `4.2PageAndData01.zip` | 0.3 MB | `PageAndData01/01_Complete/` | 页面与数据系列第 1 课：只有登录页，练 UI 布局与输入框取值 | `LoginPage.ets` |
| `5PageAndData02.zip` | 8.7 MB | `PageAndData02/02_StartingPoint/`、`02_Complete/` | 第 2 课：登录页 → 主页面跳转，提供"起点版/完成版"两套代码对照练习 | `LoginPage.ets`、`MainPage.ets` |
| `6UIAbilityLifeCycle.zip` | 14.4 MB | `UIAbilityLifeCycle/` | UIAbility 生命周期演示：入口 Ability 在各生命周期回调里通过 `eventHub` 发消息，页面用 `@StorageProp` + `eventHub.on` 实时列出回调顺序 | `Index.ets`、`EntryAbility.ets`、`model/ModelData.ets` |
| `7PageAndData03.zip` | 9.8 MB | `PageAndData03/03_StartingPoint/`、`03_Complete/` | 第 3 课：继续扩展登录 + 主页，补状态保存与数据组织 | `LoginPage.ets`、`MainPage.ets` |
| `8PageAndData04.zip` | 10.9 MB | `PageAndData04/04_StartingPoint/`、`04_Complete/` | 第 4 课：新增目标页 `GoalPage`，引入 `RDBStoreUtil` 用关系型数据库做本地持久化 | `GoalPage.ets`、`common/database/RDBStoreUtil.ets` |
| `ArkTSAlgorithm.zip` | 3.5 MB | `ArkTSAlgorithm-master/` | ArkTS 简单算法示例，即仓库根目录 [`ArkTSAlgorithm`](../ArkTSAlgorithm/README.md) 工程的原始包 | `pages/Index.ets` + `view/*CustomDialog.ets` |

## 二、用途

- **对照学习**：`5/7/8` 三个包都给了 `StartingPoint` 与 `Complete` 两版，可以先按起点版自己写，再和完成版对比。
- **补齐仓库里没有的知识点**：ToDoList（列表渲染与数据模型）、UIAbilityLifeCycle（Ability 生命周期回调顺序）、RDB 持久化，这三块只在 demo 里出现，根目录三个工程没覆盖。
- **原始归档**：`3Login` 与 `ArkTSAlgorithm` 与仓库工程重复，保留是为了留存课程原始素材，实际看代码建议直接用根目录那两个工程。

## 三、怎么用

1. 解压任意 zip 到本地任意目录（**建议解压到仓库外**，避免和上面同名工程混淆）。
2. DevEco Studio → `Open` → 选择解压出的工程目录（例如 `ToDoList/`，注意 `PageAndData02` 这类需要再进一层选 `02_Complete`）。
3. 等待依赖同步 → 运行 `entry` 模块。
4. 环境要求与根 README 一致：DevEco Studio 6.0.0+、HarmonyOS SDK 6.0.0。

## 四、说明

- 包内文件保留课程原始版权头（部分为 Huawei Device Co., Ltd. 的 Apache-2.0 示例代码），仅作学习参考。
- `6UIAbilityLifeCycle`、`8PageAndData04` 用到了 `eventHub`、`@StorageProp`、`RDBStoreUtil` 等进阶 API，直接运行前请确认 SDK 版本匹配。
