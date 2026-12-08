@Entry
@Component
export struct pageFourTmp {
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State services: Array<string> = ['会议', '投票', '签到', '打印'];
  build() {
    NavDestination() {
      Column() {
        Text("使用Grid构建网格")
        Grid() {
          ForEach(this.services, (service:string) => {
            GridItem() {
              Text(service)
            }
          }, (service:string):string => service)
        }
        .rowsTemplate(('1fr 1fr') as string)
        .columnsTemplate(('1fr 1fr') as string)
      }
      .width('100%')
      .height('100%')
    }.title("NavDestinationTitle4")
    .onBackPressed(() => {
      const popDestinationInfo = this.pageInfos.pop(); // 弹出路由栈栈顶元素
      console.info('pop' + '返回值' + JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}