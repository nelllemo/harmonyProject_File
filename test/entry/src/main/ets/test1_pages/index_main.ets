import { pageFifTmp } from './PageFif';
import { pageOneTmp } from './PageOne';
import { pageThreeTmp } from './PageThree';
import { pageFourTmp } from './PageFour';
import { pageTwoTmp } from './PageTwo';

@Entry
@Component
struct NavigationExample {
  @State toolTmp:ToolbarItem[] = [
    { value: "func1", icon: $r('app.media.account'), action: () => {} },
    { value: "func2", icon: $r('app.media.account'), action: () => {} },
    { value: "func3", icon: $r('app.media.account'), action: () => {} }
  ]
  @Provide('pageInfos') pageInfos: NavPathStack = new NavPathStack()
  private arr: number[] = [1, 2, 3,4,5];

  @Builder
  pageMap(name: string) {
    if (name === "NavDestinationTitle1") {
      pageOneTmp();
    } else if (name === "NavDestinationTitle2") {
      pageTwoTmp();
    } else if (name === "NavDestinationTitle3") {
      pageThreeTmp();
    }else if (name === "NavDestinationTitle4") {
      pageFourTmp();
    }else if (name === "NavDestinationTitle5") {
      pageFifTmp();
    }
  }

  build() {
    Column() {
      Navigation(this.pageInfos) {
        TextInput({ placeholder: 'search...' })
          .width("90%")
          .height(40)
          .backgroundColor('#FFFFFF')

        List({ space: 12 }) {
          ForEach(this.arr, (item: number) => {
            ListItem() {
              Text("Page" + item)
                .width("100%")
                .height(72)
                .backgroundColor('#FFFFFF')
                .borderRadius(24)
                .fontSize(16)
                .fontWeight(500)
                .textAlign(TextAlign.Center)
                .onClick(() => {
                  this.pageInfos.pushPath({ name: "NavDestinationTitle" + item });
                })
            }
          }, (item: number) => item.toString())
        }
        .width("100%")
        .margin({ top: 12 })
      }
      .titleMode(NavigationTitleMode.Full)
      .title("主标题")
      //split模式会将界面分为两个区域：左侧为导航菜单，右侧为内容展示区域
      //.mode(NavigationMode.Split)
      .mode(NavigationMode.Auto)
      .navDestination(this.pageMap)
      .menus([
        {
          value: "编辑", icon: $r('app.media.edit'), action: () => {
        }
        },
        {
          value: "筛选", icon: $r('app.media.sift'), action: () => {
        }
        },
        {
          value: "清理", icon: $r('app.media.delete'), action: () => {
        }
        },
        {
          value: "购物", icon:$r('app.media.shopping'), action: () => {
        }
        },
        {
          value: "设置", icon: $r('app.media.menu'), action: () => {
        }
        },
        {
          value: "更新", icon: $r('app.media.reset'), action: () => {
        }
        },
        {
          value: "关于我们", icon: $r('app.media.about'), action: () => {
        }
        }
      ])
      .toolbarConfiguration(this.toolTmp)
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F1F3F5')
  }
}