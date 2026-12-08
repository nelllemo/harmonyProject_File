# test —— 状态管理与 ArkUI 组件练习合集

> HarmonyOS / ArkTS 练习工程 · Bundle 名：`com.example.myapplication` · 工程名 `test`
> 课程实验 + 自学练手代码，2025 年 12 月整理留存。

## 一、这个工程是做什么的

一个"知识点练习仓库"，把 ArkUI 最常用的状态管理装饰器和布局组件拆成若干独立页面，每个页面只讲清一件事。工程里有三组相互独立的内容：

### 第 1 组：状态传递三兄弟对比（`pages/Index.ets`）

父组件持有 `@State count`，同时挂两个子组件：

| 子组件 | 装饰器 | 现象 |
| --- | --- | --- |
| `ChildProp` | `@Prop count: number` | 子组件自增只改自己的副本，父组件不受影响（单向拷贝） |
| `ChildLink` | `@Link parentCount: number` | 子组件自增立即同步回父组件（双向绑定，父组件传 `$count`） |

点三个按钮即可直观看出"单向 / 双向"的区别。

### 第 2 组：可观察数据与跨层共享

**`pages/Bookshelf.ets` —— 书架点赞列表**
- 数据模型 `Book` 用 `@Observed` 装饰，字段用 `@Track` 精确追踪（`title`/`author`/`likes`/`liked`）
- 列表项 `BookItem` 用 `@ObjectLink` 接收单个对象、`@Link` 接收数组
- 支持：点赞 / 取消点赞（计数 ±1）、删除书籍、跳转
- 练习点：`@Observed` + `@ObjectLink` 为何能精确刷新，以及 `@Track` 的粒度控制

**`pages/InterestList.ets` —— 兴趣清单（Map 版）**
- `@Provide` 在父层提供 `Map<number, string>` 与 `interestCount`，子组件 `@Consume` 直接消费
- 支持：输入框添加、随机添加示例兴趣、重置为默认三条（Reading/Music/Sports）、清空全部
- 练习点：`@Provide/@Consume` 跨层级传值（不必层层透传），以及 `Map` 变更后如何触发刷新（配合总数变量）

### 第 3 组：导航与组件实验（`test1_pages/`）

入口是 `index_main.ets`：一个 `Navigation` 组件 + `NavPathStack`，列表里 `Page1~Page5` 点击后 `pushPath` 到对应 `NavDestination`，顶部还配置了 `menus`（编辑/筛选/清理/购物/设置/更新/关于）与 `toolbarConfiguration`。

| 文件 | 内容 | 练习点 |
| --- | --- | --- |
| `PageOne.ets` | 图片展示 | `Image` + 滤镜（`blur` / `grayscale` 等）效果 |
| `PageTwo.ets` | 学生列表 | `List` + `ListItem` 构建列表、`Student` 数据类、触底加载更多（`onReachEnd` + 模拟追加数据） |
| `PageThree.ets` | 文本显示专题 | `Text` 的 `maxLines` 与 `textOverflow`：Clip（截断）/ Ellipsis（省略号）/ MARQUEE（跑马灯，含 `marqueeOptions`） |
| `PageFour.ets` | 服务宫格 | `Grid` / `GridItem` 四宫格（会议、投票、签到、打印），网格间距与列宽配置 |
| `PageFif.ets` | Tabs + Swiper 联动 | 自定义 `IDataSource`（`MyDataSource`）给 `Swiper` 做懒加载、`TabsController` 与 `SwiperController` 双向联动、页签颜色数组 |
| `Second.ets` / `Third.ets` | 最基础页面跳转 | `router.pushUrl` 页面跳转与返回（Third 页显示学号信息） |
| `if-else.ets` | 条件渲染 | `if/else` 控制组件显隐 + `@State` 计数 |
| `if-else-state.ets` | 同上，拆子组件 | 子组件内 `@State` 自增，父组件不联动 |
| `if-else-link.ets` | 同上，改 `@Link` | 子组件与父组件联动，与上一版对照 |

## 二、用途

- **速查手册**：想确认某个装饰器/组件怎么写，直接翻对应文件，每份代码都很短。
- **答辩/面试素材**：`@State` vs `@Prop` vs `@Link` vs `@Provide/@Consume` vs `@Observed/@ObjectLink` 的差异，用这个工程三个页面对比讲最清楚。
- **课程实验留档**：`Second`/`Third`/`if-else` 系列是课堂实验原样代码。

## 三、目录结构

```
test/
├── AppScope/app.json5
├── entry/src/main/
│   ├── ets/
│   │   ├── entryability/EntryAbility.ets
│   │   ├── entrybackupability/EntryBackupAbility.ets
│   │   ├── pages/
│   │   │   ├── Index.ets              # @State / @Prop / @Link 对比
│   │   │   ├── Bookshelf.ets          # @Observed / @Track / @ObjectLink 点赞书架
│   │   │   └── InterestList.ets       # @Provide / @Consume Map 兴趣清单
│   │   └── test1_pages/
│   │       ├── index_main.ets         # Navigation + NavPathStack 导航入口
│   │       ├── PageOne ~ PageFif.ets  # 5 个 NavDestination 示例页
│   │       ├── Second.ets / Third.ets # router 跳转示例
│   │       └── if-else*.ets           # 条件渲染三连
│   ├── module.json5
│   └── resources/
│       ├── base/                      # 颜色、尺寸、字符串、图片（fig1~4、shopping.svg 等）
│       ├── dark/element/color.json    # 深色模式配色
│       └── rawfile/
├── entry/src/mock/mock-config.json5    # 接口 mock 配置
├── entry/src/test/                     # 本地单元测试（LocalUnit.test.ets）
├── entry/src/ohosTest/                  # 设备侧测试（Ability/Index/List 用例）
└── entry/src/main/resources/base/profile/main_pages.json  # 已注册页面
```

## 四、怎么跑起来

**默认入口**（`main_pages.json` 已注册的三页）：
1. DevEco Studio 6.0.0+ → `Open` 选择 `test` 目录，同步依赖。
2. 运行 `entry`，启动进入 `pages/Index`（`@Prop` / `@Link` 对比页）。
3. 想看另外两页：把 `main_pages.json` 的首项临时改成 `pages/Bookshelf` 或 `pages/InterestList`（首页只负责状态对比，没有做跳转入口）。

**导航示例（`test1_pages`）默认不启动**：`index_main.ets` 虽然带 `@Entry`，但没有写进 `main_pages.json`。想跑时把 `main_pages.json` 改成：

```json
{
  "src": [
    "test1_pages/index_main",
    "pages/Index",
    "pages/InterestList",
    "pages/Bookshelf"
  ]
}
```

再运行即可看到 Page1~Page5 的导航列表。

## 五、环境要求

| 项目 | 版本 |
| --- | --- |
| DevEco Studio | 6.0.0 Release 及以上 |
| HarmonyOS SDK | 6.0.0 Release 及以上 |
| HarmonyOS 系统 | 5.0.5 Release 及以上 |
| 测试依赖 | `@ohos/hypium`、`@ohos/hamock`（同步依赖时自动安装） |

## 六、笔记（踩坑记录）

- `@Prop` 是**值拷贝**，且只在父组件数据源变化时刷新；子组件内改动不会回传，这点和 `@Link` 正好对照。
- `@Observed` 修饰类、`@ObjectLink` 接收实例，二者必须配对使用；给字段加 `@Track` 可缩小刷新范围，但只有被追踪的字段变化才会触发 UI 更新。
- `Map`、`Set` 这类集合类型在 ArkUI 里不是天然可观察对象，`InterestList` 里额外维护 `interestCount` 就是为了强制刷新。
- `Swiper` 用 `IDataSource` 时，`registerDataChangeListener` 空实现也能跑，但数据动态变化时需自己触发刷新。
- 工程保留了 `local.properties` 之外的构建配置；`local.properties`（本机 SDK 路径）已从仓库中移除，首次打开需让 IDE 重新生成。
