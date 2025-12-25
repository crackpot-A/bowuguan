// 导入必要的模块
import webview from '@ohos.web.webview';
import common from '@ohos.app.ability.common';

@Entry
@Component
export struct WebPage {
  // 获取上下文
  private context: common.Context = getContext(this) as common.Context;

  // 创建控制器
  private controller: webview.WebviewController = new webview.WebviewController();

  build() {
    Column() {
      // 使用Web组件加载HTML
      Web({
        src: $rawfile("zhexian.html"),
        controller: this.controller
      })
        .width('100%')
        .height('100%')
        .onPageBegin((event) => {
          console.info('Page loading started');
        })
        .onPageEnd((event) => {
          console.info('Page loading finished');
        })

    }
    .width('100%')
    .height('100%')
  }
}