// 子组件：使用 @Prop（单向传递，子组件修改不会影响父级）
@Component
struct ChildProp {
  @Prop count: number=0;          // 接收父组件传递的计数
  @State localCount: number = this.count;

  build() {
    Column() {
      Text(`子组件Prop: ${this.count}`) // 显示接收的计数值
        .fontSize(20)
      Button('子组件Prop+1')
        .onClick(() => {
          this.count++;    // 仅修改本地数据
        })
    }
  }
}

// 子组件：使用 @Link（双向绑定，子组件修改会同步到父级）
@Component
struct ChildLink {
  @Link parentCount: number;

  build() {
    Column() {
      Text(`子组件Link: ${this.parentCount}`)
        .fontSize(20)
      Button('子组件Link+1')
        .onClick(() => {
          this.parentCount++; // 修改会同步到父级
        })
    }
  }
}

// 父组件
@Entry
@Component
struct CounterParent {
  @State count: number = 0;

  build() {
    Column({ space: 10 }) {
      Text(`父组件计数: ${this.count}`)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)

      Button('父组件+1')
        .onClick(() => {
          this.count++;
        })
      ChildProp({ count: this.count })
      ChildLink({ parentCount: $count })
    }
    .padding(20)
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}