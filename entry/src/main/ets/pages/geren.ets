// PersonalInfoPage.ets
import router from '@ohos.router';

@Entry
@Component
export struct geren {
  @State avatar: Resource = $r('app.media.chun01'); // 请替换为你的头像资源
  @State studentId: string = '20230001';
  @State hobbies: string[] = ['编程', '阅读', '运动', '音乐'];
  @State gender: string = '男';
  @State motto: string = '天道酬勤，厚德载物';

  build() {
    Column() {
      // 顶部标题
      Text('个人信息')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 30 })
        .fontColor('#d4237a')

      // 头像
      Image(this.avatar)
        .width(120)
        .height(120)
        .borderRadius(60)
        .border({ width: 3, color: '#d4237a' })
        .margin({ bottom: 20 })

      // 学号信息
      Row() {
        Text('学号:')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')
          .margin({ right: 10 })
        Text(this.studentId)
          .fontSize(18)
          .fontColor('#666')
      }
      .margin({ bottom: 15 })

      // 性别信息
      Row() {
        Text('性别:')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')
          .margin({ right: 10 })
        Text(this.gender)
          .fontSize(18)
          .fontColor('#666')
      }
      .margin({ bottom: 15 })

      // 爱好信息
      Row() {
        Text('爱好:')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333')
          .margin({ right: 10 })
        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.hobbies, (hobby: string) => {
            Text(hobby)
              .fontSize(16)
              .fontColor('#fff')
              .backgroundColor('#d4237a')
              .borderRadius(10)
              .padding(8)
              .margin({ right: 8, bottom: 8 })
          })
        }
      }
      .margin({ bottom: 20 })

      // 格言卡片
      Column() {
        Text('人生格言')
          .fontSize(16)
          .fontColor('#d4237a')
          .margin({ bottom: 8 })
        Text(this.motto)
          .fontSize(18)
          .fontStyle(FontStyle.Italic)
          .textAlign(TextAlign.Center)
          .fontColor('#555')
      }
      .width('90%')
      .padding(20)
      .border({ width: 1, color: '#d4237a', radius: 12 })
      .margin({ bottom: 30 })

      // 退出按钮
      Button('退出登录', { type: ButtonType.Capsule })
        .width('60%')
        .height(50)
        .fontSize(18)
        .fontColor('#fff')
        .backgroundColor('#d4237a')
        .margin({ bottom: 30 })
        .onClick(() => {
          router.pushUrl({ url: 'pages/LoginPage' }); // 替换为你的LoginPage路径
        })

    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#fff9f9')
  }
}