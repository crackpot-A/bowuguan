import { userDB } from './UserDatabase';
import router from '@ohos.router';

@Entry
@Component
struct RegisterPage {
  @State username: string = '';
  @State password: string = '';
  @State confirmPassword: string = '';
  @State errorMessage: string = '';
  @State successMessage: string = '';
  @State isLoading: boolean = false;

  build() {
    Stack({ alignContent: Alignment.Top }) {
      // 背景图片
      Image($r('app.media.jing111'))
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)

      Column() {
        // 标题
        Text('注册')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 40 })
          .fontColor(Color.White)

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
          .margin({ bottom: 20 })
          .type(InputType.Password)
          .backgroundColor(Color.White)
          .borderRadius(10)
          .padding(10)
          .onChange((value: string) => {
            this.password = value;
          })

        // 确认密码输入框
        TextInput({ placeholder: '请确认密码' })
          .width('80%')
          .height(50)
          .margin({ bottom: 30 })
          .type(InputType.Password)
          .backgroundColor(Color.White)
          .borderRadius(10)
          .padding(10)
          .onChange((value: string) => {
            this.confirmPassword = value;
          })

        // 错误消息
        if (this.errorMessage) {
          Text(this.errorMessage)
            .fontSize(14)
            .fontColor(Color.Red)
            .margin({ bottom: 10 })
        }

        // 成功消息
        if (this.successMessage) {
          Text(this.successMessage)
            .fontSize(14)
            .fontColor(Color.Green)
            .margin({ bottom: 10 })
        }

        // 注册按钮
        Button('注册', { type: ButtonType.Capsule })
          .width('80%')
          .height(50)
          .margin({ bottom: 20 })
          .backgroundColor('#FF8C00') // 深菊色
          .fontColor(Color.White)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .onClick(async () => {
            if (!this.username || !this.password || !this.confirmPassword) {
              this.errorMessage = '所有字段不能为空';
              return;
            }

            if (this.password !== this.confirmPassword) {
              this.errorMessage = '两次输入的密码不一致';
              return;
            }

            this.isLoading = true;
            this.errorMessage = '';
            try {
              const userExists = await userDB.checkUserExists(this.username);
              if (userExists) {
                this.errorMessage = '用户名已存在';
                return;
              }

              const isRegistered = await userDB.registerUser(this.username, this.password);
              if (isRegistered) {
                this.successMessage = '注册成功！';
                // 3秒后自动跳转到登录页面
                setTimeout(() => {
                  router.back();
                }, 3000);
              }
            } catch (err) {
              this.errorMessage = '注册失败，请重试';
            } finally {
              this.isLoading = false;
            }
          })
          .opacity(this.isLoading ? 0.7 : 1)

        // 返回登录链接
        Row() {
          Text('已有账号？')
            .fontSize(14)
            .fontColor(Color.White)

          Text('返回登录')
            .fontSize(14)
            .fontColor('#FF0000')
            .decoration({type:TextDecorationType.Underline})
            .onClick(() => {
              router.back();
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




