import { BusinessError } from '@kit.BasicServicesKit';  //处理业务错误的类
@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)  //字体加粗
        //添加按钮
        Button(){
          Text('Text')
            .fontSize(30)
            .fontWeight(FontWeight.Bold)
        }
        .type(ButtonType.Capsule)  //Button的类型为Capsule
        .margin({
          top:20    //顶部有20的边距
        })
        .background('#0D9FFB')
        .width('40%')
        .height('5%')
        //添加按钮跳转事件
        .onClick(()=>{
          //当按钮被点击时，输出一条日志信息表示按钮点击成功。
          console.info(`Succeeded in clicking the 'Next' button.`)
          //获取UIContext
          let uiContext:UIContext=this.getUIContext();
          let router=uiContext.getRouter();
          //跳转到第二页
          //使用router.pushUrl方法尝试跳转到第二页，并处理跳转成功或失败的情况，分别在控制台输出成功或错误信息。
          router.pushUrl({url:'pages/Second'}).then(()=>{
            console.info('Succeeded in jumping to the second page.')
          }).catch((err:BusinessError)=>{
            console.error(`Failed to jump to the second page.Code is ${err.code},message is ${err.message}`)
          })
        })
        Button(){
          Text('Text2')
            .fontSize(30)
            .fontWeight(FontWeight.Bold)
        }
        .type(ButtonType.Capsule)  //Button的类型为Capsule
        .margin({
          top:20    //顶部有20的边距
        })
        .background('#0D9FFB')
        .width('40%')
        .height('5%')
        //添加按钮跳转事件
        .onClick(()=> {
          //当按钮被点击时，输出一条日志信息表示按钮点击成功。
          console.info(`Succeeded in clicking the 'Next' button.`)
          //获取UIContext
          let uiContext: UIContext = this.getUIContext();
          let router = uiContext.getRouter();
          //跳转到第二页
          //使用router.pushUrl方法尝试跳转到第二页，并处理跳转成功或失败的情况，分别在控制台输出成功或错误信息。
          router.pushUrl({ url: 'pages/Third' }).then(() => {
            console.info('Succeeded in jumping to the second page.')
          }).catch((err: BusinessError) => {
            console.error(`Failed to jump to the second page.Code is ${err.code},message is ${err.message}`)
          })
        })
      }
      .width('100%')
    }
    .height('100%')
  }
}