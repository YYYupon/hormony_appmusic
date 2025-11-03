import { songs } from '../constant/music'
import { PlayState } from '../model/music'
import { emitter } from '@kit.BasicServicesKit'
import AVPlayerClass from '../utils/AVPalyerClass'

@Entry
@Component



struct Play {





  @State
  playState: PlayState = {} as PlayState

  //订阅方法[接收方法]
  aboutToAppear(): void {
    emitter.on(
      {eventId:0},
      (data)=>{
        this.playState = data.data as PlayState
      })
  }

  //时间转换方法
  number2time(number: number){
    // '00:00'    71000/1000 -> 71
    const second = Math.floor(number/1000);
    if( second >= 60){
      const minute = Math.floor(second/60);//得到分钟
      return `${minute.toString().padStart(2,'0')}:${second%60}`
    }else{
      return `00:${second.toString().padStart(2,'0')}`
    }
  }

  build() {
    //播放页
    Column(){
      //图片
      Stack(){
        //专辑图片的设置
        Row(){
          Row(){
            Image(this.playState.img)
              .width('70%')
              .border({radius:400})
          }
          .backgroundImage($r('app.media.ic_cd'))//背景图片
          .backgroundImageSize(ImageSize.Cover)//填充
          .justifyContent(FlexAlign.Center)//水平居中
          .width('100%')//宽度
          .border({radius:400})//圆角
          .clip(true)//裁剪
          .aspectRatio(1)//长宽比
        }
        .margin({top: 50})
        .width('90%')//宽度
        .aspectRatio(1)//长宽比
        .justifyContent(FlexAlign.Center)//水平居中
        .padding(24)//内边距
        //唱针图片设置
        Image($r('app.media.ic_stylus'))
          .width(200)
          .aspectRatio(1)//长宽比
          .rotate({angle:-55,centerX:30,centerY:0})
          .animation({
            duration:500
          })
      }

      //歌曲信息[歌曲名与作者]
      Stack(){
        // 第一个
        Column({space:8}){
          Text(this.playState.name)
            .fontSize(28)//字体大小
            .fontWeight(700)//字体粗细
            .fontColor('#4bb0c4')//字体颜色
          Text(this.playState.author)
            .fontSize(18)//字体大小
            .fontColor('#4bb0c4')//字体颜色
        }
        .layoutWeight(1)//占满剩余空间
        .justifyContent(FlexAlign.Center)//水平居中
        .zIndex(5)//层级控制 , 数值大的在上面
        // 第二个
        /*Column({space:8}){
          Text('奢香夫人')
            .fontSize(28)//字体大小
            .fontWeight(700)//字体粗细
            .fontColor(Color.Red)//字体颜色
          Text("凤凰传奇")
            .fontSize(18)//字体大小
            .fontColor(Color.Red)//字体颜色
        }
        .layoutWeight(1)//占满剩余空间
        .justifyContent(FlexAlign.Center)//水平居中
        .zIndex(3)//层级控制 , 数值小的在下面*/
      }
      .margin({top: 20})

      //操作[收藏, 评论, hot, 下载]
      Row(){
        Badge({value:'99+',style:{badgeSize:12,badgeColor:'#45CCCCCC'}}){
          Image($r('app.media.ic_like'))
            .width(24)
            .fillColor(Color.White)
        }
        Badge({value:'10w',style:{badgeSize:12,badgeColor:'#45CCCCCC'}}){
          Image($r('app.media.ic_comment_o'))
            .width(24)
            .fillColor(Color.White)
        }
        Badge({value:'hot',style:{badgeSize:12,badgeColor:'#45CCCCCC'}}){
          Image($r('app.media.ic_bells_o'))
            .width(24)
            .fillColor(Color.White)
        }
        Badge({value:'vip',style:{badgeSize:12,badgeColor:'#45CCCCCC'}}){
          Image($r('app.media.ic_download_o'))
            .width(24)
            .fillColor(Color.White)
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceAround)//均分
      .margin({top:40})

      //播放
      Column(){
        //进度条
        Row({space:4}){//space 间隔
          Text(this.number2time(this.playState.time)).fontSize(12).fontColor(Color.White)//播放时间
          //进度条
          Slider({value:0 , min:0 , max:100})
            .layoutWeight(1)//占满剩余空间
            .blockColor(Color.White)//进度条颜色
            .selectedColor(Color.White)//进度条选中颜色
            .trackColor('#ccc5c5c5')//进度条背景颜色
            .trackThickness(4)//进度条宽度
          Text(this.number2time(this.playState.duration)).fontSize(12).fontColor(Color.White)//总时长
        }
        .width('100%') //宽度
        .padding(24) //内边距
        //播放操作[上一首 , 下一首 , 播放 , 暂停]
        Row(){

          Button({ type: ButtonType.Normal, stateEffect: true }) {
            Image($r('app.media.ic_auto'))
              .fillColor(Color.White)
              .width(30)

          }
          .backgroundColor('rgba(0,0,0,0)')
          .onClick(() => {

          })


          Button({ type: ButtonType.Normal, stateEffect: true }) {
            Image($r('app.media.ic_prev'))
              .fillColor(Color.White)
              .width(30)

          }
          .backgroundColor('rgba(0,0,0,0)')
          .onClick(() => {
            AVPlayerClass.player.reset()
            AVPlayerClass.player.pause()
            if (this.playState.playIndex === 0) {
              this.playState.playIndex = songs.length - 1
            } else {
              this.playState.playIndex--
            }
            AVPlayerClass.singlePlay(songs[this.playState.playIndex])
            AVPlayerClass.updateState()
            AVPlayerClass.isPlay = true

          })



          //播放和暂停
          Button({ type: ButtonType.Normal, stateEffect: true }) {
            Image(this.playState.isPlay ? $r('app.media.ic_pause') : $r('app.media.ic_play'))
              .fillColor(Color.White)
              .width(30)
          }
          .backgroundColor('rgba(0,0,0,0)') // 设置透明背景
          .onClick(() => {
            if (AVPlayerClass.isPlay) {
              AVPlayerClass.player.pause()
            } else {
              AVPlayerClass.player.play()
            }
            AVPlayerClass.isPlay = !AVPlayerClass.isPlay
            AVPlayerClass.updateState()
          })




          Button({ type: ButtonType.Normal, stateEffect: true }) {
            Image($r('app.media.ic_next'))
              .fillColor(Color.White)
              .width(30)
          }
          .backgroundColor('rgba(0,0,0,0)')
          .onClick(() => {
            AVPlayerClass.player.pause()
            AVPlayerClass.player.reset()
            if (this.playState.playIndex === songs.length - 1) {
              this.playState.playIndex = 0
            } else {
              this.playState.playIndex++
            }

            AVPlayerClass.singlePlay(songs[this.playState.playIndex])
            AVPlayerClass.updateState()

          })




          Image($r('app.media.ic_song_list'))
            .fillColor(Color.White)
            .width(30)
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceAround)//均分
      }
    }
    .width('100%')
    .height('100%')
    .backgroundImage(this.playState.img)//背景图片
    .backgroundImageSize(ImageSize.Cover)//ImageSize.Cover
    .backgroundBlurStyle(BlurStyle.BACKGROUND_ULTRA_THICK)//模糊
    //扩展安全区域
    .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
  }
}