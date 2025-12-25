import { bianmin } from "./bianmin";
import { daolan } from "./daolan";
import { geren } from "./geren";
import { NewsList } from "./NewsList";
import { WebPage } from "./WebPage";


export const Path_Main = 'pages/MainPage';

@Entry
@Component
struct MainPage {
  swiperController: SwiperController = new SwiperController();
  @State selectedIndex: number = 0;

  @Builder
  myBuilder(itemIndex: number, title: string, icon1: ResourceStr, icon2: ResourceStr) {
    Column() {
      Image(itemIndex === this.selectedIndex ? icon2 : icon1)
        .width(25)
        .height(25)
      Text(title)
        .fontColor(itemIndex === this.selectedIndex ? Color.Red : Color.Black)
        .margin({ top: 2 })
        .fontSize(12)
    }
    .width('100%')
    .height(50)
    .onClick(() => {
      this.selectedIndex = itemIndex;
    })
  }

  build() {
    Tabs({
      barPosition: BarPosition.End,
      index: this.selectedIndex
    }) {
      // 首页Tab
      TabContent() {
        Column() {
          // 将轮播图移到首页Fragment
          Swiper(this.swiperController) {
            Text("")
              .width('98%')
              .height(150)
              .backgroundImage($r('app.media.ban01'))
              .backgroundImageSize({ "width": "100%", "height": "100%" })
              .textAlign(TextAlign.Center)
              .fontSize(30)

            Text("")
              .width('98%')
              .height(150)
              .backgroundImage($r('app.media.ban02'))
              .backgroundImageSize({ "width": "100%", "height": "100%" })
              .textAlign(TextAlign.Center)
              .fontSize(30)

            Text("")
              .width('98%')
              .height(150)
              .backgroundImage($r('app.media.ban03'))
              .backgroundImageSize({ "width": "100%", "height": "100%" })
              .textAlign(TextAlign.Center)
              .fontSize(30)
          }
          .height(150)
          .loop(true)
          .autoPlay(true)
          .interval(3000)


          // 首页其他内容
          WebPage()
        }
      }
      .tabBar(this.myBuilder(0, '展览', $r('app.media.home000'), $r('app.media.home111')))

      // 其他Tab保持不变
      TabContent() { daolan() }
      .tabBar(this.myBuilder(1, '导览', $r('app.media.dao000'), $r("app.media.dao111")))

      TabContent() { bianmin() }
      .tabBar(this.myBuilder(2, '便民', $r('app.media.min000'), $r('app.media.min111')))


    }
    .barPosition(BarPosition.End)
    .barWidth('100%')
    .barHeight(60)
    .width('100%')
    .height('100%')
    .backgroundColor(Color.White)
  }
}