import {media} from '@kit.MediaKit'
import { SongType } from '../model/music';
import { emitter } from '@kit.BasicServicesKit';

export default class AVPlayerClass {
  //属性
  //1.播放器
  // 定义了一个静态属性 player，类型为 media.AVPlayer，用于存储音频播放器实例
  static player: media.AVPlayer = {} as media.AVPlayer;
  //2.歌曲时长
  static duration: number = 0
  //3. 播放时长
  static time: number = 0
  //4. 是否播放
  static isPlay: boolean = false
  //5. 播放模式
  static playMode: 'auto'|'repeat'|'random' = 'auto'
  //6. 播放列表
  static playList: SongType[] = []
  //7. 当前播放索引
  static playIndex: number = 0
  //-------------------------------------------------------
  //方法
  //1.初始化播放器
  static async init() {
    //创建一个播放器,  初始化到了当前类AVPlayerClass的player属性上
    AVPlayerClass.player = await media.createAVPlayer();
    // 监听播放器的状态变化
    AVPlayerClass.player.on('stateChange', (state) => {
      switch (state){
      //初始化状态
        case 'initialized':
          //准备
          AVPlayerClass.player.prepare()
          break;
      //准备状态
        case 'prepared':
          //播放
          AVPlayerClass.player.play()
          break;
      }
    })
    // 监听播放器的歌曲时长
    AVPlayerClass.player.on('durationUpdate', (duration) => {
      AVPlayerClass.duration = duration
    })
    // 监听播放器的播放进度
    AVPlayerClass.player.on('timeUpdate', (time) => {
      AVPlayerClass.time = time
      //console.log('播放进度：', time)
      AVPlayerClass.updateState()//发布信息
    })
  }

  //2.单曲播放
  static async singlePlay(song:SongType){
    // 播放列表 与 播放索引
    // AVPlayerClass.playList.unshift(song)
    // AVPlayerClass.playIndex = 0
    // // 重置-> 让状态机进入闲置状态 -> 进行播放源的设置[达到切歌效果]
    // await AVPlayerClass.player.reset()
    // //设置 播放源
    // AVPlayerClass.player.url = song.url



    //上面代码没有优化.下面代码优化过的
    // 判断song.id在playList列表中是否存在
    const index = AVPlayerClass.playList.findIndex(item => item.id === song.id)
    if(index >= 0){//大于等于0就表明列表中已存在
      //正在播放
      if(AVPlayerClass.player.url === song.url){
        //继续播放
      }else{
        //切换
        await AVPlayerClass.player.reset()
        AVPlayerClass.player.url = song.url
      }
    }else{
      //添加
      AVPlayerClass.playList.unshift(song)
      AVPlayerClass.playIndex = 0
      //切换
      await AVPlayerClass.player.reset()
      AVPlayerClass.player.url = song.url
    }
  }

  //3.发布信息
  static updateState(){
    emitter.emit({
      eventId: 0
    },{
      data: {
        duration: AVPlayerClass.duration,
        time: AVPlayerClass.time,
        isPlay: AVPlayerClass.isPlay,
        playMode: AVPlayerClass.playMode,
        playList: AVPlayerClass.playList,
        playIndex: AVPlayerClass.playIndex,
        img: AVPlayerClass.playList[AVPlayerClass.playIndex].img,
        name: AVPlayerClass.playList[AVPlayerClass.playIndex].name,
        author: AVPlayerClass.playList[AVPlayerClass.playIndex].author,
      }
    })
  }
}