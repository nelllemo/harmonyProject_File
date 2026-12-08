//使用List构建列表
class Student {
  id: string;
  name: string;

  constructor(id: string, name: string) {
    this.id = id;
    this.name = name;
  }
}
@Entry
@Component
export struct pageTwoTmp{
  @Consume('pageInfos') pageInfos: NavPathStack;
  @State studentList: Array<Student> = [
    new Student('1', '小明'),
    new Student('2', '小王'),
    new Student('3', '小张'),
    new Student('4', '小李'),
    new Student('5', '小赵'),
    new Student('6', '小孙'),
    new Student('7', '小吴'),
    new Student('8', '小郑'),
    new Student('9', '小王'),
    new Student('10', '小王'),
    new Student('11', '新同学1'),
    new Student('12', '新同学2')
  ];
  @State isListReachEnd: boolean = false;

  private loadMoreData() {
    // 实际项目需对接API获取数据
    const newData = [
      new Student('13', '新同学3'),
      new Student('14', '新同学4')
    ];
    this.studentList = this.studentList.concat(newData);
    this.isListReachEnd = newData.length === 0;
  }

  build() {
    NavDestination() {
      Column() {
        Text("使用List构建列表")
          .fontSize(24)
          .margin({ bottom: 20 })

        List() {
          ForEach(this.studentList, (item: Student, index: number) => {
            ListItem() {
              Flex({ alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start }) {
                Image($r('app.media.about'))
                  .width(40)
                  .height(40)
                  .margin({ right: 15 })

                Text(item.name)
                  .fontSize(18)
                  .fontColor(Color.Black)
              }
              .padding(10)
              .width('100%')
            }
            .margin({ top: 10, bottom: 10 })
          }, (item: Student) => item.id)
        }
        .onReachEnd(() => {
          if (!this.isListReachEnd) {
            this.loadMoreData();
          }
        })
        .divider({ strokeWidth: 1, color: 0xFFEEEEEE })
        .width('100%')
        .layoutWeight(1)
      }
      .padding(20)
      .width('100%')
      .height('100%')
    }
    .title("NavDestinationContent2")
    .onBackPressed(() => {
      const popDestinationInfo = this.pageInfos.pop();
      console.info('Route stack pop:' + JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}