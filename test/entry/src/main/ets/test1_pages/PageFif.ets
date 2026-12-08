class MyDataSource implements IDataSource {
  private list: number[] = [];

  constructor(list: number[]) {
    this.list = list;
  }

  totalCount(): number {
    return this.list.length;
  }

  getData(index: number): number {
    return this.list[index];
  }

  registerDataChangeListener(listener: DataChangeListener): void {
  }

  unregisterDataChangeListener() {
  }
}
@Entry
@Component
export struct pageFifTmp {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State fontColor: string = '#182431';
  @State selectedFontColor: string = '#007DFF';
  @State currentIndex: number = 0;
  private list: number[] = [];
  private tabsController: TabsController = new TabsController();
  private swiperController: SwiperController = new SwiperController();
  private swiperData: MyDataSource = new MyDataSource([]);
  private tabColors: string[] = ['#FFC0CB', '#4169E1', '#FFFF00', '#008000']; // 粉色, 蓝色, 黄色, 绿色

  aboutToAppear(): void {
    for (let i = 0; i <= 9; i++) {
      this.list.push(i);
    }
    this.swiperData = new MyDataSource(this.list);
  }

  @Builder tabBuilder(index: number, name: string) {
    Column() {
      Text(name)
        .fontColor(this.currentIndex === index ? this.selectedFontColor : this.fontColor)
        .fontSize(16)
        .fontWeight(this.currentIndex === index ? 500 : 400)
        .lineHeight(22)
        .margin({ top: 17, bottom: 7 })
      Divider()
        .strokeWidth(2)
        .color('#007DFF')
        .opacity(this.currentIndex === index ? 1 : 0)
    }
    .width('20%')
    .backgroundColor(this.tabColors[index % this.tabColors.length]) // 使用颜色映射
  }
  build() {
    NavDestination() {
      Column() {
        Text("使用Swiper构建轮播")
        Tabs({ barPosition: BarPosition.Start, controller: this.tabsController }) {
          ForEach(this.list, (index: number) => {
            TabContent()
              .tabBar(this.tabBuilder(index, '页签 ' + this.list[index]))
              .backgroundColor(this.tabColors[index % this.tabColors.length]) // 使用颜色映射
          })
        }
        .onTabBarClick((index: number) => {
          this.currentIndex = index;
          this.swiperController.changeIndex(index, true);
        })
        .barMode(BarMode.Scrollable)
        .backgroundColor('#F1F3F5')
        .height(56)
        .width('100%')
        Swiper(this.swiperController) {
          LazyForEach(this.swiperData, (item: number) => {
            Column() {
              Text(item.toString())
                .onAppear(() => {
                  console.info('onAppear ' + item.toString());
                })
                .onDisAppear(() => {
                  console.info('onDisAppear ' + item.toString());
                })
                .width('100%')
                .height('40%')
                .textAlign(TextAlign.Center)
                .fontSize(30)
            }
            .width('100%')
            .height('100%')
            .backgroundColor(this.tabColors[item % this.tabColors.length])
          }, (item: string) => item)
        }
        .loop(false)
        .indicator(new DotIndicator() // 新增指示器配置
          .itemWidth(12)
          .itemHeight(12)
          .selectedItemWidth(18)
          .color(Color.Gray)
          .selectedColor('#007DFF'))
        .duration(300) // 调整切换速度
        .onSelected((index: number) => {
          console.info("onSelected:" + index);
          this.currentIndex = index;
          this.tabsController.changeIndex(index);
        }
        )
      }
      .height('100%')
    }
    .title("NavDestinationTitle5")
    .onBackPressed(() => {
      const popDestinationInfo = this.pageInfos.pop(); // 弹出路由栈栈顶元素
      console.info('pop' + '返回值' + JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}
