import { songs } from '../constant/music'
import { SongType } from '../model/music'
import { router } from '@kit.ArkUI'
import AVPlayerClass from '../utils/AVPalyerClass';

@Entry
@Component


struct Index {
  build() {
    Column(){
      Row(){
        Text('音乐列表')
          .fontColor('#fff')//字体颜色
          .fontSize(18)//字体大小
          .fontWeight(700)//字体加粗
        Button(){
          Text('添加音乐')
            .width(18)
            .fontColor('#fff')
            .textAlign(TextAlign.End)
        }.onClick(() => {
          router.pushUrl({
            url: 'pages/FormPage',
          })
        })

      }.width('100%')
      .width('100%')//宽度
      .padding(24)//设置内边距上, 下, 左,  右, 都是24
      Row(){
        List({space:10}){
          ForEach(songs , (song : SongType) => {
            ListItem(){
              Row(){
                Image(song.img)
                  .width(60)//图片宽度
                    //.borderRadius(8)//设置图片圆角
                  .border({radius: 8})//设置图片圆角
                Column({space:10}){
                  Text(song.name)
                    .fontColor('#fff')
                  Row({space:5}){
                    Text('VIP')
                      .fontSize(14)//字体大小
                      .fontColor(Color.Orange)//字体颜色
                      .border({radius:16,width:1,color:Color.Orange })//设置圆角, 边框宽度, 边框颜色
                      .padding({left: 8, right: 8,top: 2, bottom: 2})//设置内边距
                    Text(song.author)
                      .fontColor('#fff')
                  }
                }
                .padding({left: 16})
                .alignItems(HorizontalAlign.Start)//水平左对齐
                .layoutWeight(1)//占满剩余空间

                Image($r('app.media.ic_more'))
                  .width(20)
                  .fillColor(Color.White)
              }
            }.onClick(()=>{
              console.log('logData' , `${song.name}被点击了` )
              //页面跳转

              router.pushUrl({
                url: 'pages/Play',
              })
              //播放音乐
              AVPlayerClass.singlePlay(song)
            })
          })
        }
        .width('100%')
        .height('100%')
        .padding({left: 24, right: 24})//左右的内边距分别是24
      }
    }
    .width('100%')//宽度
    .height('100%')//高度
    .backgroundColor('#111113')//背景色
    //扩展安全区域
    .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
  }
}