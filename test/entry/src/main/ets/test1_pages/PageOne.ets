//显示图片，为图片添加滤镜效果 fig1.png fig2, fig3.png fig4.png
@Entry
@Component
export struct pageOneTmp {
  @Consume('pageInfos') pageInfos: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Text("显示图片，为图片添加滤镜效果")
        Row() {
          Image($r('app.media.fig1'))
            .width('30%')
            .aspectRatio(1)
            .margin(10)
          Image($r('app.media.fig1'))
            .width('30%')
            .aspectRatio(1)
            .margin(10)
            .colorFilter([
              1, 1, 0, 0, 0,
              0, 1, 0, 0, 0,
              0, 0, 1, 0, 0,
              0, 0, 0, 1, 0
            ])
        }
        .justifyContent(FlexAlign.Center)
        .width('100%')
      }.width('100%').height('100%')
    }
    .title("NavDestinationTitle1")
    .onBackPressed(() => {
      const popDestinationInfo = this.pageInfos.pop();
      console.info('Route stack pop:' + JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}