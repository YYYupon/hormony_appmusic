import http from '@ohos.net.http'
import {  updateSongs } from '../constant/music'
import { SongType } from '../model/music'


//定义一个 LoadMusicClass 类
export default class LoadMusicClass{
  //初始化方法
  static init(){
    console.log('ininlog' , 'LoadMusicClass类中的init方法执行成功');
    //通过http.createHttp()创建一个httpRequest对象
    const httpRequest =  http.createHttp()
    //发送请求时:不可以使用localhost,需要使用自己电脑的ip地址
    // cmd 里面通过 ipconfig 获取ip地址
    httpRequest.request('http://192.168.206.253:8081/searchMusic',{
      method: http.RequestMethod.GET, //get请求
      header: {
        'Content-Type': 'application/json' //设置请求头json数据格式
      },
      extraData: {}, //用来向服务器发送请求参数的
      readTimeout:60000
    })
      .then((response) => { //成功
        let jsonString: string
        if( response.result instanceof  ArrayBuffer ){
          const  uint8Array = new Uint8Array(response.result);
          jsonString = ''
          for(let i = 0 ; i < uint8Array.length; i++){
            jsonString += String.fromCharCode(uint8Array[i])
          }
          jsonString = decodeURIComponent(escape(jsonString))
        }else if( typeof  response.result ===  'string'){
          jsonString = response.result;
        }else{
          throw new Error("不支持的数据类型");
        }
        // jsonString[字符串] 转换成json对象
        const rawSongs:SongType[] = JSON.parse(jsonString);
        updateSongs(rawSongs);
      })
      .catch((err: Error) => { //失败
        console.log("error" , '错误内容:' + err.message);
      })
  }
}