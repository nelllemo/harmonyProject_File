# harmonyProject_File

HarmonyOS（ArkTS / ArkUI）学习期工程归档。

本仓库整理自 2025 年 10 月至 12 月学习《移动终端软件开发》期间在 DevEco Studio 中完成的练习与示例工程，共 4 个目录：3 个可直接运行的 ArkTS 工程 + 1 个课程配套示例压缩包合集。仓库内容保持学习时的原样，未做功能改动，仅补充了说明文档。

---

## 目录总览

| 目录 | 工程 / Bundle 名 | 类型 | 一句话功能 | 主要技术点 |
| --- | --- | --- | --- | --- |
| [`ArkTSAlgorithm/`](ArkTSAlgorithm/README.md) | ArkTSAlgorithm<br>`com.example.arktsalgorithm` | 可运行工程 | 用 ArkTS 实现 5 个基础算法，并通过自定义弹窗交互展示结果 | ArkTS 基础语法、自定义 `CustomDialog`、`@Builder`、组件化封装 |
| [`Login/`](Login/README.md) | LoginDemo<br>`com.huawei.logindemo` | 可运行工程 | 登录页 → 首页 → 底部 Tab（首页 / 我的）→ 退出登录的完整页面流转 Demo | 页面路由、`Tabs` 组件、状态管理、UI 测试（Hypium）、C++ Native 模块 |
| [`test/`](test/README.md) | test<br>`com.example.myapplication` | 可运行工程 | 状态管理与组件练习合集：`@State/@Prop/@Link/@Consume` 对比、可观察列表、Navigation 导航、List/Grid/Tabs/Swiper/Text 等组件实验 | 装饰器状态管理、`@Observed`/`@Track`、`Navigation` + `NavPathStack`、`IDataSource` 懒加载 |
| [`demo/`](demo/README.md) | —（8 个压缩包） | 课程配套素材 | 课程随堂示例的原始 zip 包（待办清单、页面与数据系列、UIAbility 生命周期等） | 与上面的工程同源，可解压后单独在 DevEco Studio 打开 |

---

## 各工程功能与用途

### 1. ArkTSAlgorithm —— ArkTS 基础算法练习

**功能**：一个列表页 + 5 个按钮，点击后弹出对应算法结果或输入框。

- 打印 1000 以内的水仙花数
- 九九乘法表（结果输出到日志，弹窗提示查看日志）
- 判断输入字符串是否为回文字符串
- 字符串反转
- 判断输入年份是否为闰年

**用途**：练习 ArkTS 语法、组件封装、`CustomDialogController` 自定义弹窗、父子组件传值与回调，是入门阶段最典型的"算法 + UI 交互"练习。核心算法集中在 `common/utils/Method.ets`，UI 与算法分离，可单独复用。

### 2. Login —— 登录 Demo（页面流转）

**功能**：

1. 启动进入登录页，输入账号密码（任意字符即可，只做非空校验）
2. 点击登录跳转首页，首页为商品/品牌展示型布局
3. 底部 `Tabs` 在「首页」与「我的」之间切换
4. 「我的」页含头像信息、通知开关、数据管理、清缓存、隐私协议等列表项，底部「退出登录」回到登录页

**用途**：演示 DevEco Studio 的高效开发链路——UI 预览、真机运行与调试（ArkTS + C++ 跨语言调试）、自动化测试框架。工程内附带 `ohosTest` 测试用例（`LoginFunction.test.ets` 等）和一个 C++ `libentry` 原生模块，适合作为"新工程模板"参考页面组织方式（`pages` / `view` / `viewmodel` / `common` 分层）。

### 3. test —— 状态管理与组件练习合集

**功能**（三部分，彼此独立，可通过 `main_pages.json` 或临时入口页切换）：

1. **状态管理对比页**（`pages/Index.ets`）：父组件同时挂载两个子组件，一个用 `@Prop`（单向拷贝，子组件自增不影响父级），一个用 `@Link`（双向同步），点击按钮即可直观对比差异。
2. **可观察数据页**（`pages/Bookshelf.ets`、`pages/InterestList.ets`）：
   - 书架：`@Observed` + `@ObjectLink` + `@Track` 实现书籍列表的点赞、取消点赞、计数与删除；
   - 兴趣列表：`@Consume` 跨层级共享 `Map<number, string>`，支持手动添加、随机添加、重置为默认、清空，并实时联动总数。
3. **导航与组件实验**（`test1_pages/`，以 `index_main.ets` 为入口）：
   - `PageOne`：Image 图片 + 滤镜效果
   - `PageTwo`：`List` 构建学生列表，含触底加载更多
   - `PageThree`：`Text` 超长文本处理（`textOverflow` 的 Clip / Ellipsis / MARQUEE 跑马灯）
   - `PageFour`：`Grid` 服务宫格（会议、投票、签到、打印）
   - `PageFif`：`Tabs` + `Swiper` 联动，自定义 `IDataSource` 实现懒加载
   - `Second` / `Third`：最基础的页面跳转（`router`）
   - `if-else` / `if-else-state` / `if-else-link`：条件渲染与状态同步的三组对比

**用途**：课程实验与自学的"练手仓库"，覆盖从装饰器状态管理到布局容器、导航栈的常用知识点；每个文件都是可独立阅读的最小示例，适合当作 ArkUI 组件速查手册使用。

### 4. demo —— 课程配套示例包

包含 8 个 zip：`3Login`、`4.1ToDoList`、`4.2PageAndData01`、`5PageAndData02`、`6UIAbilityLifeCycle`、`7PageAndData03`、`8PageAndData04`、`ArkTSAlgorithm`。其中 `3Login` 与 `ArkTSAlgorithm` 与仓库前两个工程同源（`3Login` 与 `Login` 代码完全一致）。逐个说明见 [`demo/README.md`](demo/README.md)。

---

## 运行环境

| 项目 | 版本 |
| --- | --- |
| IDE | DevEco Studio 6.0.0.868（Release） |
| HarmonyOS SDK | 6.0.0（Release） |
| 兼容系统 | HarmonyOS 5.0.5 Release 及以上 |
| 语言 / 框架 | ArkTS + ArkUI（声明式开发） |
| 构建工具 | hvigor（工程内 `hvigorfile.ts` 已随附） |

## 如何打开与运行

1. DevEco Studio → `File` → `Open`，选择 `ArkTSAlgorithm`、`Login` 或 `test` 其中一个目录（**不要**直接打开仓库根目录，根目录不是工程）。
2. 首次打开会提示 `ohpm install` / `Sync`，等待依赖同步完成（工程内未提交 `oh_modules` 与 `build` 产物，需本地重新生成）。
3. 选择 `Phone` 模拟器或已连接的真机，点击 `Run 'entry'`。
4. `demo/` 下的 zip 解压后，用同样方式打开解压出的工程目录。

## 说明

- `ArkTSAlgorithm`、`Login` 源自华为官方 Codelab 示例工程，用于学习与练习，版权归原作者所有；`test` 与 `demo` 为课程实验与随堂素材。
- 仓库仅为学习留档，不含生产级后端、真实账号体系或网络请求；登录逻辑不做真实鉴权。
- 已通过 `.gitignore` 排除 `oh_modules/`、`build/`、`.hvigor/`、`.idea/`、`.preview/`、`.cxx/`、`local.properties` 等本机生成内容。
