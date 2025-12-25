import { router } from '@kit.ArkUI'

// NewsList.ets
@Entry
@Component
export struct NewsList {
  @State newsItems: NewsItem[] = [
    {
      image: $r("app.media.image01"),
      title: "哪吒闹海",
      content: "非常好看"
    },
    {
      image: $r("app.media.image02"),
      title: "大年初一",
      content: "大家一起吃年份"
    },
    {
      image: $r("app.media.image03"),
      title: "大年三十",
      content: "我们一起去看春晚"
    },
    {
      image: $r("app.media.image04"),
      title: "武汉春晚分会场",
      content: "真的特别好看"
    },
    {
      image: $r("app.media.image05"),
      title: "大年初二",
      content: "我们走亲戚"
    },
    {
      image: $r("app.media.image06"),
      title: "初三相亲",
      content: "与对象约会"
    },
    {
      image: $r("app.media.image04"),
      title: "武汉春晚分会场",
      content: "真的特别好看"
    },
    {
      image: $r("app.media.image05"),
      title: "大年初二",
      content: "我们走亲戚"
    },
    {
      image: $r("app.media.image06"),
      title: "初三相亲",
      content: "与对象约会"
    }










  ]

  build() {
    Column() {
      // 顶部导航栏
      Row({ space: 20 }) {
        Text("推荐")
          .fontSize(18)
          .fontColor(Color.Black)
        Text("热点")
          .fontSize(18)
          .fontColor("#666666")
        Text("本地")
          .fontSize(18)
          .fontColor("#666666")
      }
      .width('100%')
      .padding(15)
      .backgroundColor(Color.White)
      .justifyContent(FlexAlign.Start)

      // 新闻列表主体
      Scroll() {
        Column() {
          ForEach(this.newsItems, (item: NewsItem) => {
            Row({ space: 10 }) {
              Image(item.image)
                .width(120)
                .height(80)
                .objectFit(ImageFit.Cover)
                .borderRadius(8)

              Column({ space: 5 }) {
                Text(item.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(Color.Black)
                  .maxLines(1)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text(item.content)
                  .fontSize(14)
                  .fontColor("#666666")
                  .maxLines(2)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)
            }
            .padding(10)
            .width('100%')
            .backgroundColor(Color.White)
            .borderRadius(8)
            .margin({ bottom: 10 })
            .onClick(() => {
              router.pushUrl({
                url: 'pages/NewsDetail',
                params: { newsItem: JSON.stringify(item) }
              })
            })
          })
        }
        .padding(10)
      }
      .backgroundColor("#f5f5f5")
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.White)
  }
}
class NewsItem {
  image: Resource = $r("app.media.image06")
  title: string = ""
  content: string = ""
}

