import { router } from '@kit.ArkUI';

// 子组件：消费并修改兴趣列表（使用 @Consume）
@Component
struct InterestConsumer {
  @Consume interestMap: Map<number, string>;
  @Consume interestCount: number;
  private newInterest: string = '';
  private defaultInterests: string[] = ['Reading', 'Music', 'Sports']; // 默认兴趣
  private exampleInterests: string[] = ['Travel', 'Cooking', 'Gaming']; // 示例兴趣

  build() {
    Column({ space: 10 }) {
      // 输入和添加
      Row() {
        TextInput({ placeholder: '添加新的兴趣' })
          .onChange((value) => {
            this.newInterest = value;
          })
          .opacity(0.46)
          .borderRadius('20.00vp')
          .width('220.00vp')
        Button('Add')
          .onClick(() => {
            if (this.newInterest) {
              const nextKey = this.interestMap.size + 1;
              this.interestMap.set(nextKey, this.newInterest);
              this.newInterest = '';
              this.interestCount = this.interestMap.size; // 更新总数
            }
          })
      }

      // 按钮组
      Column({ space: 10 }) {
        Text('批量操作')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.Center)
        Button('重置默认兴趣')
          .onClick(() => {
            this.interestMap.clear();
            this.defaultInterests.forEach((item, index) => {
              this.interestMap.set(index + 1, item);
            });
            this.interestCount = this.interestMap.size;
          })
        Button('清空所有兴趣')
          .onClick(() => {
            this.interestMap.clear();
            this.interestCount = 0;
          })
        Button('添加兴趣')
          .onClick(() => {
            const randomIndex = Math.floor(Math.random() * this.exampleInterests.length);
            const nextKey = this.interestMap.size + 1;
            this.interestMap.set(nextKey, this.exampleInterests[randomIndex]);
            this.interestCount = this.interestMap.size;
          })
      }

      // 列表显示
      Text(`我的兴趣总数: ${this.interestCount}`)
        .fontSize(20)

      Scroll() {
        Column() {
          if (this.interestMap.size === 0) {
            Text('暂无兴趣，请添加')
          } else {
            ForEach(Array.from(this.interestMap.entries()), (entry: [number, string]) => {
              Row({ space: 10 }) {
                Text(`${entry[0]}: ${entry[1]}`)
                Button('删除')
                  .onClick(() => {
                    this.interestMap.delete(entry[0]);
                    // 重新排序键（可选，保持序号连续）
                    let newMap = new Map<number, string>();
                    let newKey = 1;
                    this.interestMap.forEach((val) => {
                      newMap.set(newKey++, val);
                    });
                    this.interestMap = newMap;
                    this.interestCount = this.interestMap.size;
                  })
              }
            })
          }
        }
      }
      .height(200) // 固定高度，支持滚动
      .scrollBar(BarState.On) // 显示滚动条
    }
    .padding(20)
  }
}

// 父组件：提供兴趣列表（使用 @Provide）
@Entry
@Component
struct InterestProvider {
  @Provide interestMap: Map<number, string> = new Map();
  @Provide interestCount: number = 0;

  build() {
    Column() {
      Button('返回图书列表')
        .onClick(() => {
          router.pushUrl({ url: 'pages/Bookshelf' })
            .then(() => {
              console.info('跳转页面成功');
            })
            .catch(() => {
              console.info('跳转页面失败');
            });
        })
        .backgroundColor(Color.Red)
        .borderRadius(10)


      Text('兴趣列表管理器')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)

      InterestConsumer()
    }
    .width('100%')
    .height('100%')
    .padding(20)
  }
}