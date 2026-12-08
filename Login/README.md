# Login —— 登录 Demo（页面流转与开发工具链）

> HarmonyOS / ArkTS 示例工程 · Bundle 名：`com.huawei.logindemo`
> 工程源码基于华为官方 Codelab 示例「使用 DevEco Studio 高效开发」，英文原始说明见 [README.en.md](README.en.md)。

## 一、这个工程是做什么的

一个可完整走通"登录 → 首页 → 切换 Tab → 退出"流程的 Demo，重点不在业务，而在于演示 **DevEco Studio 的开发调试能力**：UI 预览、真机运行、ArkTS + C++ 跨语言调试、Hypium 自动化测试。

### 功能流程

1. **登录页**（`LoginPage.ets`）：账号、密码输入框，做非空校验（未填时 Toast 提示），不连接后端、不校验真实身份，任意字符即可通过。
2. **首页**（`MainPage.ets` → `HomePage.ets`）：顶部品牌/商品卡片区、「新品首发」「大牌闪购」「发现好物」等入口，点击弹出"功能未完善"Toast；含搜索框与排行榜入口。
3. **底部 Tabs**：在「首页」和「我的」之间切换，图标有选中/未选中两套状态图。
4. **我的页**（`MinePage.ets`）：用户头像与邮箱、推送通知开关、数据管理、菜单设置、清除缓存、隐私协议等列表项，底部「退出登录」回到登录页。
5. **自动化测试**（`entry/src/ohosTest/`）：`LoginFunction.test.ets`、`Ability.test.ets`、`List.test.ets`，用 Hypium 框架驱动 UI 断言。
6. **Native 模块**（`entry/src/main/cpp/`）：`hello.cpp` + `CMakeLists.txt`，编译出 `libentry.so`，用于演示 ArkTS 侧调用 C++ 的跨语言调试。

## 二、用途

- **当新工程模板用**：目录已按 `pages` / `view` / `viewmodel` / `common(constants|data|utils)` 分层，适合作为"多页面 + 底部 Tab"类 App 的起手结构。
- **学调试与测试**：一份工程里同时包含真机调试配置、UI 测试用例、C++ 原生库，是理解 DevEco Studio 工具链最省事的样本。
- **学页面流转**：登录页与主页之间用 `router` 跳转，`MainPage` 用 `Tabs` 组织子视图，退出时清理路由栈。

## 三、目录结构

```
Login/
├── AppScope/app.json5                          # 应用配置（bundleName = com.huawei.logindemo）
├── entry/
│   ├── src/main/
│   │   ├── cpp/                                # Native 层
│   │   │   ├── hello.cpp                       # C++ 实现（libentry）
│   │   │   ├── CMakeLists.txt
│   │   │   └── types/libentry/                 # 对外 d.ts 声明
│   │   ├── ets/
│   │   │   ├── common/
│   │   │   │   ├── constants/                  # CommonConstants / StyleConstants（文案与样式常量）
│   │   │   │   ├── data/SourceData.ets         # 首页卡片、列表静态数据
│   │   │   │   └── utils/                      # Logger、CommonUtils、GlobalContext、MultipleDevicesUtils
│   │   │   ├── entryability/EntryAbility.ets   # 入口 Ability
│   │   │   ├── pages/
│   │   │   │   ├── LoginPage.ets               # 登录页
│   │   │   │   └── MainPage.ets                # 主页面容器（Tabs）
│   │   │   ├── view/
│   │   │   │   ├── HomePage.ets                # 首页内容
│   │   │   │   └── MinePage.ets                # 我的页内容
│   │   │   └── viewmodel/                      # ItemData 数据模型、MainViewModel
│   │   ├── module.json5
│   │   └── resources/                          # 字符串（zh_CN/en_US）、图标资源
│   └── src/ohosTest/                           # 自动化测试（Hypium）
│       ├── ets/test/LoginFunction.test.ets     # 登录流程用例
│       ├── ets/testability/                    # 测试承载 Ability
│       └── ets/testrunner/OpenHarmonyTestRunner.ts
├── screenshots/device/LoginDemo.gif            # 演示动图
├── build-profile.json5
├── hvigorfile.ts
└── oh-package.json5
```

## 四、怎么跑起来

1. DevEco Studio 6.0.0+ → `Open` → 选择 `Login` 目录。
2. 同步依赖后选择 `entry` 运行；也可在打开 `LoginPage.ets` 时用右侧 **Previewer** 直接预览 UI（无需设备）。
3. 操作路径：输入任意账号密码 → 登录 → 首页浏览 → 切到「我的」→ 退出登录。
4. 跑测试：右键 `entry/src/ohosTest` → `Run 'OhosTest'`（需连接设备/模拟器）。

## 五、环境要求

| 项目 | 版本 |
| --- | --- |
| DevEco Studio | 6.0.0 Release 及以上 |
| HarmonyOS SDK | 6.0.0 Release 及以上（含 Native SDK，C++ 模块需要） |
| HarmonyOS 系统 | 5.0.5 Release 及以上 |
| 依赖 | `@ohos/hypium`（测试框架，未提交 `oh_modules`，同步后自动安装） |

## 六、笔记

- 页面文案全部走 `resources/base/element/string.json` + `zh_CN` / `en_US` 两套资源，改文案不用动代码，是官方示例的规范做法。
- `MultipleDevicesUtils.ets` 里对断点（`sm`/`md`/`lg`）做了判断，为平板/折叠屏适配预留了钩子。
- 登录只是流程演示：**没有真实鉴权、没有网络请求、账号密码不做长度与格式校验**，切勿直接用于生产。
