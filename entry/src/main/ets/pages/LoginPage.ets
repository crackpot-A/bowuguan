import { userDB } from './UserDatabase';
import router from '@ohos.router';

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  @State errorMessage: string = '';
  @State isLoading: boolean = false;

  build() {
    Stack({ alignContent: Alignment.Top }) {
      // 背景图片
      Image($r('app.media.jing000'))
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)

      Column() {
        // 标题
        Text('国家博物馆系统')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 40 })
          .fontColor(Color.White)

        // 图标
        Image($r('app.media.icon'))
          .width(100)
          .height(100)
          .margin({ bottom: 40 })
          .borderRadius(50)

        // 用户名输入框
        TextInput({ placeholder: '请输入用户名' })
          .width('80%')
          .height(50)
          .margin({ bottom: 20 })
          .type(InputType.Normal)
          .backgroundColor(Color.White)
          .borderRadius(10)
          .padding(10)
          .onChange((value: string) => {
            this.username = value;
          })

        // 密码输入框
        TextInput({ placeholder: '请输入密码' })
          .width('80%')
          .height(50)
          .margin({ bottom: 30 })
          .type(InputType.Password)
          .backgroundColor(Color.White)
          .borderRadius(10)
          .padding(10)
          .onChange((value: string) => {
            this.password = value;
          })

        // 错误消息
        if (this.errorMessage) {
          Text(this.errorMessage)
            .fontSize(14)
            .fontColor(Color.Red)
            .margin({ bottom: 10 })
        }

        // 登录按钮
        Button('登录', { type: ButtonType.Capsule })
          .width('80%')
          .height(50)
          .margin({ bottom: 20 })
          .backgroundColor('#FF8C00') // 深菊色
          .fontColor(Color.White)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .onClick(async () => {
            if (!this.username || !this.password) {
              this.errorMessage = '用户名和密码不能为空';
              return;
            }

            this.isLoading = true;
            try {
              const isValid = await userDB.validateUser(this.username, this.password);
              if (isValid) {
                router.pushUrl({ url: 'pages/MainPage' });
              } else {
                this.errorMessage = '用户名或密码错误';
              }
            } catch (err) {
              this.errorMessage = '登录失败，请重试';
            } finally {
              this.isLoading = false;
            }
          })
          .opacity(this.isLoading ? 0.7 : 1)

        // 注册链接
        Row() {
          Text('还没有账号？')
            .fontSize(14)
            .fontColor(Color.White)

          Text('立即注册')
            .fontSize(14)
            .fontColor('#FF0000')
            .decoration({type:TextDecorationType.Underline})
          // .decoration({ type: TextDecorationType.Underline })
            .onClick(() => {
              router.pushUrl({ url: 'pages/RegisterPage' });
            })
        }
        .margin({ top: 20 })
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .width('100%')
    .height('100%')
  }
}










