import http from '@ohos.net.http'
@Entry
@Component
  // @Preview
struct FormPage {
  @State songid: string = ''
  @State name: string = ''
  @State author: string = ''
  @State img: string = ''
  @State url: string = ''


  submitData() {
    const httpRequest = http.createHttp() // 创建请求实例

    httpRequest.request(
      'http://127.0.0.1:8080/submitTableData',
      {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json'
        },
        extraData: {
          id: this.songid,
          name: this.name,
          author: this.author,
          img: this.img,
          url: this.url,
        },
        readTimeout: 60000
      }
    ).then((res) => {
      console.info('请求成功，响应数据：', res.result)
    }).catch((err: Error) => {
      console.error('请求失败：', err)
    })
  }

  build() {
    Column({ space: 10 }) {
      TextInput({ placeholder: '请输入id', text: this.songid })
        .onChange(value => this.songid = value)
      TextInput({ placeholder: '请输入音乐名', text: this.name })
        .onChange(value => this.name = value)
      TextInput({ placeholder: '请输入作者', text: this.author })
        .onChange(value => this.author = value)
      TextInput({ placeholder: '请输入图片', text: this.img })
        .onChange(value => this.img = value)
      TextInput({ placeholder: '请输入源地址', text: this.url })
        .onChange(value => this.url = value)

      Button('提交数据')
        .onClick(() => this.submitData())
    }
    .padding(20)
  }
}