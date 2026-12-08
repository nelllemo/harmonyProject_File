import { router } from '@kit.ArkUI';

// 可观察的书籍数据模型
@Observed
class Book {
  @Track title: string;
  @Track author: string;
  @Track likes: number = 0;
  @Track liked: boolean = false;

  constructor(title: string, author: string) {
    this.title = title;
    this.author = author;
  }

  toggleLike() {
    this.liked = !this.liked;
    this.likes += this.liked ? 1 : -1;
  }
}

// 书籍项组件
@Component
struct BookItem {
  @ObjectLink book: Book;
  @Link books: Book[];

  build() {
    Row() {
      Column({ space: 5 }) {
        Text(this.book.title)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)

        Text(this.book.author)
          .fontSize(14)
          .fontColor('#666666')
      }
      .layoutWeight(1)

      // 点赞按钮
      Column({ space: 5 }) {
        Button(this.book.liked ? '❤取消点赞' : '❤点赞')
          .backgroundColor('#DB7093')
          .borderColor(Color.Transparent)
          .fontSize(16)
          .fontColor(this.book.liked ? '#FF0000' : 'black')
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.book.toggleLike();
          })

        Text(`${this.book.likes}`)
          .fontSize(14)
          .fontColor('#666666')
        // 删除按钮
        Button('删除')
          .backgroundColor('#FF0000')
          .borderColor(Color.Transparent)
          .fontSize(16)
          .fontColor('white')
          .onClick(() => {
            const index = this.books.indexOf(this.book);
            if (index !== -1) {
              const newBooks = [...this.books];
              newBooks.splice(index, 1);
              this.books = newBooks;
            }
          })
      }
      .alignItems(1)
    }
    .padding({
      left: 15,
      right: 15,
      top: 10,
      bottom: 10
    })
    .border({ width: 1, color: '#eeeeee' })
    .borderRadius(8)
  }
}

// 页面入口组件
interface BookInfo {
  title: string;
  author: string;
}

@Entry
@Component
struct Bookshelf {
  @State books: Book[] = [];
  // 预设一些书籍数据
  private presetBooks: BookInfo[] = [
    { title: '《三国演义》', author: '罗贯中' },
    { title: '《红楼梦》', author: '曹雪芹' },
    { title: '《西游记》', author: '吴承恩' },
    { title: '《水浒传》', author: '施耐庵' },
    { title: '《围城》', author: '钱钟书' },
    { title: '《活着》', author: '余华' },
    { title: '《百年孤独》', author: '加西亚·马尔克斯' },
    { title: '《1984》', author: '乔治·奥威尔' }
  ];

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        // 返回按钮
        Button('< 返回')
          .backgroundColor('＃87CEFA')
          .borderColor(Color.Transparent)
          .fontSize(16)
          .fontColor('black')
          .onClick(() => {
            router.pushUrl({ url: 'pages/InterestList' }).then(() => {
              console.info('Succeeded in jumping to the page.')
            })
          })

        // 标题
        Text('我的书架')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        // 兴趣页面跳转按钮
        Button('兴趣')
          .backgroundColor('＃87CEFA')
          .borderColor(Color.Transparent)
          .fontSize(16)
          .fontColor('black')
          .onClick(() => {
            // 跳转到兴趣页面
            router.pushUrl({ url: 'pages/InterestList' });
          })
      }
      .padding({ left: 10, right: 10 })
      .height(50)
      .backgroundColor('#f5f5f5')

      // 添加随机书籍按钮
      Button('添加随机书籍')
        .width('80%')
        .margin({ top: 10, bottom: 10 })
        .onClick(() => {
          this.addRandomBook();
        })

      // 书籍列表
      Scroll() {
        Column() {
          ForEach(this.books, (book: Book, index: number) => {
            BookItem({ book: book, books: this.books })
          }, (item: Book, index: number) => `${item.title}_${item.author}_${index}`)
        }
        .padding({ left: 10, right: 10 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }

  // 添加随机书籍的方法
  addRandomBook(): void {
    const randomIndex: number = Math.floor(Math.random() * this.presetBooks.length);
    const newBook: Book = new Book(
      this.presetBooks[randomIndex].title,
      this.presetBooks[randomIndex].author
    );
    this.books = [...this.books, newBook];
  }
}