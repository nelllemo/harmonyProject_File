import { BusinessError } from '@kit.BasicServicesKit';  //处理业务错误的类
@Entry
@Component
struct Third{
  @State message: string='Third page:23软工A2陈熙雅';

  build() {
    Row(){
      Column(){
        Text(this.message)
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
        Button(){
          Text('Black to First page')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }
        .type(ButtonType.Capsule)
        .margin({
          top:20
        })
        .background('#0D9FFB')
        .width('40%')
        .height('5%')
        //返回按钮绑定onClick事件，单机按钮返回第一页
        .onClick(()=>{
          console.info("Succeeded in clicking the 'Next' button.")
          //获取UIContext
          let uiContext:UIContext=this.getUIContext();
          let router=uiContext.getRouter();
          //跳转到第一页
          //使用router.pushUrl方法尝试跳转到第一页，并处理跳转成功或失败的情况，分别在控制台输出成功或错误信息。
          router.pushUrl({url:'pages/Index'}).then(()=>{
            console.info('Succeeded in jumping to the first page.')
          }).catch((err:BusinessError)=>{
            console.error(`Failed to jump to the second page.Code is ${err.code},message is ${err.message}`)
          })
        })
        Button(){
          Text('Black to Second page')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
        }
        .type(ButtonType.Capsule)
        .margin({
          top:20
        })
        .background('#0D9FFB')
        .width('40%')
        .height('5%')
        //返回按钮绑定onClick事件，单机按钮返回第二页
        .onClick(()=>{
          console.info("Succeeded in clicking the 'Next' button.")
          //获取UIContext
          let uiContext:UIContext=this.getUIContext();
          let router=uiContext.getRouter();
          //跳转到第二页
          router.back();
          console.info('Succeeded in jumping to the first page.');
        })
      }
      .width('100%')
    }
    .height('100%')
  }
}