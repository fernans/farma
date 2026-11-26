package  {
import flash.events.Event;
import flash.events.MouseEvent;
import flash.events.NetStatusEvent;
import flash.events.IOErrorEvent;
import flash.net.URLLoaderDataFormat;
import flash.net.URLRequestMethod;
import flash.net.URLRequestHeader;
import flash.net.URLVariables;
import flash.display.MovieClip;
import flash.net.SharedObject;
import flash.utils.Timer;
import flash.events.TimerEvent;
import flash.media.Camera;
import flash.display.BitmapData;
import flash.utils.ByteArray;
import flash.geom.Matrix;
import flash.display.Loader;
import flash.media.Sound;
public class f001 extends MovieClip {
public var f43:Number=NaN;
public var f36:Video=null;
public const f26:Number=1;
public const f45:Number=5;
public var f30:NetStream=null;
public var f25:NetConnection=null;
public var f013:Array=["01.mov","02.mov","03.mov","04.mov","05.mov"];
public const f39:Number=7;
public const f003:Number=9;
public const f40:String="media/largo.mov";
public var f009:Number=1;
public var f54:Number=5;
public const f004:Number=2;
public const f006:Number=3;
public const f011:String="media/intro.mov";
public const f33:Number=10;
public const f002:Number=4;
public var f014Total:Number=0;
public var f62:Number=0;
public const f59:Number=100;
public const f58:String="/farma/topten.php";
public const f007:Number=11;
public var f012:Number=0;
public var f61:Number=0;
public var f34:Boolean=false;
public var f51:String="localhost";
public var f63:Array=[1,2,3,4,5];
public const f44:Number=6;
public const f27:Number=8;
public var f014:Array=["06.mov","07.mov","08.mov","09.mov","10.mov","11.mov","12.mov","13.mov","14.mov","15.mov","16.mov","17.mov","18.mov","19.mov","20.mov","21.mov","22.mov","23.mov","24.mov","25.mov","26.mov","27.mov","28.mov","29.mov","30.mov","31.mov","32.mov","33.mov","34.mov","35.mov","36.mov","37.mov","38.mov","39.mov","40.mov","41.mov","42.mov","43.mov","44.mov","45.mov"];
public var f019:Array=null;
public var f016:Number=NaN;
public function key(e:KeyboardEvent=null) {
if (f021!=null) {
f021.reset();
f021.start();}}
public function f48(e:Object=null) {
if (f43<f007) TweenNano.delayedCall(0.1,f020,[f43+1]); else TweenNano.delayedCall(0.1,f020,[f004]);}
import flash.events.AsyncErrorEvent;
import flash.display.StageScaleMode;
public function f020(e:Number=NaN) {
if (isNaN(e)) return;
f022(e);
var antiguo:Number=f43;
f43=e;
gotoAndStop(f43);
f49(antiguo);}
public function onPlayStatus(status:Object):void {}
public var f38:Array=null;
public var f015:String=null;
public const f008:String="/farma/check.php";
function f31(event:NetStatusEvent):void  { 
switch(event.info.code) {  
case "NetStream.Play.Stop":
var f30:NetStream=(event.target as NetStream);
if (f30!=null) {
if (f43==this.f004) {
if (f009>=f54) {
f009=0;
f30.play(this.f40);
} else {
f009++;
f30.play(this.f32);}
} else if (f43==this.f45) {
f020(this.f44);
} else if (f43==this.f44) {
f020(this.f39);}}
break;}}
public function f49(antiguo:Number) {
switch (f43) {
case f004:
if (f25==null) {
f25=new NetConnection();
f25.connect(null);}
if (f30==null) {
f30=new NetStream(f25);
f30.client=this;
f30.addEventListener(NetStatusEvent.NET_STATUS, f31);
f30.addEventListener(AsyncErrorEvent.ASYNC_ERROR, f37);}
if (f36==null) {
f36=new Video(stage.stageWidth, stage.stageHeight);
f36.attachNetStream(f30);
addChild(f36);
stage.addEventListener(MouseEvent.CLICK, f48);}
f30.play(f32);
break;
case f26:
f50=SharedObject.getLocal("farma","/");
if (f50!=null && f50.data.f51!=null) fServer.text=f50.data.f51;
bContinuar.addEventListener(MouseEvent.CLICK, f47);
break;
case f27:
f021.reset();
f021.start();
if (b1.tag==f016) b1.gotoAndStop("acierto");
if (b2.tag==f016) b2.gotoAndStop("acierto");
if (b3.tag==f016) b3.gotoAndStop("acierto");
if (b4.tag==f016) b4.gotoAndStop("acierto");
if (b5.tag==f016) b5.gotoAndStop("acierto");
if (b6.tag==f016) b6.gotoAndStop("acierto");
if (b7.tag==f016) b7.gotoAndStop("acierto");
if (b8.tag==f016) b8.gotoAndStop("acierto");
if (b9.tag==f016) b9.gotoAndStop("acierto");
if (b10.tag==f016) b10.gotoAndStop("acierto");
if (b11.tag==f016) b11.gotoAndStop("acierto");
if (b12.tag==f016) b12.gotoAndStop("acierto");
if (b13.tag==f016) b13.gotoAndStop("acierto");
if (b14.tag==f016) b14.gotoAndStop("acierto");
var s:Sound;
if (this.f34) {
mensajes.gotoAndStop("bien");
s=new SoundWin();
this.f012+=this.f59;
tPuntos.text="Puntos: "+f012.toFixed();
} else {
mensajes.gotoAndStop("mal");
s=new SoundLoose();}
this.f014Total++;
var destino:Number=this.f44;
if (this.f014Total>=this.f33) destino=this.f003;
s.play();
TweenNano.delayedCall(6,f020,[destino]);
break;
case f002:
noRegistrado.visible=false;
break;
case f45:
if (f30==null) {
f30=new NetStream(f25);
f30.client=this;
f30.addEventListener(NetStatusEvent.NET_STATUS, f31);
f30.addEventListener(AsyncErrorEvent.ASYNC_ERROR, f37);}
if (f36==null) {
f36=new Video(stage.stageWidth, stage.stageHeight);
f36.attachNetStream(f30);
this.addChild(f36);}
f30.play(f011);
break;
case f39:
f021.reset();
f021.start();
break;
case f44:
f021.reset();
f021.start();
if (f36==null) {
f36=new Video(stage.stageWidth, stage.stageHeight);
f36.attachNetStream(f30);
holder.addChild(f36);}
tTiempo.text="Tiempo: "+this.f62.toFixed();
if (f014Total==0) { // 1a pregunta
var ii:Number=Math.floor(Math.random()*f013.length);
this.f015=f013[ii];
this.f016=f63[ii];
} else {
if (f38.length==0) {
f38=f014.slice();
f019=f35.slice();}
var i:Number=Math.floor(Math.random()*f38.length);
this.f015=f38.splice(i,1)[0];
this.f016=f019.splice(i,1)[0];}
mensajes.gotoAndStop("neutro");
f30.play("media/"+f015);
b1.gotoAndStop("neutro");
b2.gotoAndStop("neutro");
b3.gotoAndStop("neutro");
b4.gotoAndStop("neutro");
b5.gotoAndStop("neutro");
b6.gotoAndStop("neutro");
b7.gotoAndStop("neutro");
b8.gotoAndStop("neutro");
b9.gotoAndStop("neutro");
b10.gotoAndStop("neutro");
b11.gotoAndStop("neutro");
b12.gotoAndStop("neutro");
b13.gotoAndStop("neutro");
b14.gotoAndStop("neutro");
break;
case f006:
f29=NaN;
bContinuar.addEventListener(MouseEvent.CLICK, f52);
if (f021==null) {
f021=new Timer(this.f60);
f021.addEventListener(TimerEvent.TIMER, f53);}
f021.reset();
f021.start();
break;
case f003:
f021.stop();
if (f017!=null) {
this.f017.stop();
f017.removeEventListener(TimerEvent.TIMER, f017Tick);
f017=null;}
if (f30!=null) f30.pause();
if (f36!=null) {
f36=null;}
f070();
break;
case f005:
f071();
break;
case f007:
TweenNano.delayedCall(5,f020,[this.f004]);
break;
default:
break;}}
import flash.system.Capabilities;
public var f35:Array=[6,7,8,9,10,11,12,13,14,1,2,3,4,5,6,7,8,9,10,11,12,13,14,1,2,3,4,5,6,7,8,9,10,11,12,13,14,1,2,3];
public var f021:Timer=null;
public var f017:Timer=null;
import flash.media.Video;
public function f001() {
addEventListener(Event.ADDED_TO_STAGE, f018);}
import flash.display.StageDisplayState;
public function f022(nuevo:Number) {
switch (f43) {
case f005:
break;
case f007:
break;
case f26:
break;
case f006:
f021.stop();
break;
default:
break;
case f45:
if (f30!=null) {
f30.pause();}
if (f36!=null) {
stage.removeEventListener(MouseEvent.CLICK, f48);
this.removeChild(f36);
f36=null;}
f38=f014.slice();
f019=f35.slice();
f012=0;
f014Total=0;
f62=0;
if (f017==null) {
f017=new Timer(1000);
f017.addEventListener(TimerEvent.TIMER,f017Tick);}
f017.reset();
f017.start();
f34=false;
b1.tag=1; b1.addEventListener(MouseEvent.CLICK, f46);
b2.tag=2; b2.addEventListener(MouseEvent.CLICK, f46);
b3.tag=3; b3.addEventListener(MouseEvent.CLICK, f46);
b4.tag=4; b4.addEventListener(MouseEvent.CLICK, f46);
b5.tag=5; b5.addEventListener(MouseEvent.CLICK, f46);
b6.tag=6; b6.addEventListener(MouseEvent.CLICK, f46);
b7.tag=7; b7.addEventListener(MouseEvent.CLICK, f46);
b8.tag=8; b8.addEventListener(MouseEvent.CLICK, f46);
b9.tag=9; b9.addEventListener(MouseEvent.CLICK, f46);
b10.tag=10; b10.addEventListener(MouseEvent.CLICK, f46);
b11.tag=11; b11.addEventListener(MouseEvent.CLICK, f46);
b12.tag=12; b12.addEventListener(MouseEvent.CLICK, f46);
b13.tag=13; b13.addEventListener(MouseEvent.CLICK, f46);
b14.tag=14; b14.addEventListener(MouseEvent.CLICK, f46);
break;
case f44:
break;
case f39:
break;
case f004:
if (f36!=null) {
stage.removeEventListener(MouseEvent.CLICK, f48);
this.removeChild(f36);
f36=null;}
if (f30!=null) {
f30.pause();
f30.removeEventListener(NetStatusEvent.NET_STATUS, f31);
f30.removeEventListener(AsyncErrorEvent.ASYNC_ERROR, f37);
f30=null;}
break;
case f003:
break;}}
public function f47(e:Event=null) {
if (fServer.text.length>0) {
this.f51="http://"+fServer.text;
if (f50!=null ) {f50.data.f51=fServer.text;f50.flush()};
this.f48();}}
import flash.net.NetStream;
public const f32:String="media/corto.mov";
public var f50:SharedObject;
public const f57:String="/farma/foto.php";
import flash.ui.Keyboard;
public function f53(e:Event=null) {
if (f021!=null) {
f021.stop();}
if (f017!=null) {
this.f017.stop();
f017.removeEventListener(TimerEvent.TIMER, f017Tick);
f017=null;}
if (f30!=null) f30.pause();
if (f36!=null) {
f36=null;}
this.f020(this.f004);}
public function f52(e:Event=null) {
fEmail.background = true;
fEmail.backgroundColor = 0xFFFFFF;
if (fEmail.text.length==0) {
fEmail.backgroundColor = 0xFF5555; 
} else {
var vars:URLVariables=new URLVariables();
vars.email=fEmail.text;
var reqstr:String=this.f51+this.f008;
var req:URLRequest=new URLRequest(reqstr);
req.data=vars;
req.method = URLRequestMethod.POST;
var comunicar:URLLoader=new URLLoader();
comunicar.dataFormat = "VARIABLES";
comunicar.addEventListener(Event.COMPLETE, f28);
comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
f020(this.f002);
comunicar.load(req);}}
public function f018(e:Event) {
removeEventListener(Event.ADDED_TO_STAGE, f018);
stage.scaleMode=StageScaleMode.SHOW_ALL;
stage.align="";
if (!Capabilities.isDebugger) {
Mouse.hide();
stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;}
stage.addEventListener(KeyboardEvent.KEY_DOWN, key);
f020(this.f26);}
public function f28(e:Event) {
var lod:URLLoader=(e.target as URLLoader);
if (lod!=null) {
var vars:URLVariables=new URLVariables(lod.data);
if (vars!=null) {
f29=Number(vars.id);
f010=String(vars.nombre);
f56=String(vars.foto);
var permitir=Number(vars.permitir);
if (!isNaN(f29) && f29>-1) {
if (permitir>0) {
this.f020(this.f45);
} else {
yaJugado.visible=true;
TweenNano.delayedCall(3,this.f020,[this.f006]);}
} else {
noRegistrado.visible=true;
TweenNano.delayedCall(3,this.f020,[this.f006]);}}}}
function f37(event:AsyncErrorEvent):void {}
import flash.ui.Mouse;
import flash.net.URLLoader;
public function onMetaData(newMeta:Object):void {}
public function cancel(e:Event) {
f020(this.f004);}
import com.greensock.TweenNano;
import com.adobe.images.JPGEncoder;
public function f017Tick(e:Event) {
if (f43==this.f44 || this.f39 || this.f27) {
this.f62++;
tTiempo.text="Tiempo: "+this.f62.toFixed();
} else if (f017!=null) {
this.f017.stop();
f017.removeEventListener(TimerEvent.TIMER, f017Tick);
f017=null;}}
import flash.net.NetConnection;
import flash.events.KeyboardEvent;
public function f070() {
tNombre.text=f010;
tPuntos.text=f012.toFixed();
tTiempo.text=f62.toFixed();
var fotoLoad:Loader=new Loader();
foto.addChild(fotoLoad);
fotoLoad.load(new URLRequest(f56));
var vars:URLVariables=new URLVariables();
vars.id=this.f29;
vars.puntos=this.f012;
vars.tiempo=this.f62;			
var reqstr:String=this.f51+this.f55;
var req:URLRequest=new URLRequest(reqstr);			
req.data=vars;
req.method = URLRequestMethod.POST;
var comunicar:URLLoader=new URLLoader();
comunicar.dataFormat = "VARIABLES";
comunicar.addEventListener(Event.COMPLETE, responsePuntos);
comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
comunicar.load(req);}
public function f46(e:Event=null) {
if (f43==this.f39) {
var b:Holder=(e.target as Holder);
f34=(b.tag==f016);
b.gotoAndStop("fallo");
f020(this.f27);}}
public function responsePuntos(e:Event=null) {
var lod:URLLoader=(e.target as URLLoader);
if (lod!=null) {
var vars:URLVariables=new URLVariables(lod.data);
if (vars!=null) {
f29=Number(vars.id);
f61=Number(vars.puesto);
tPuesto.text=f61.toFixed()+"º";
TweenNano.delayedCall(7,this.f020,[this.f005]);}}}
public function f071() {
var reqstr:String=this.f51+this.f58+"?random="+Math.random().toFixed(10);
var req:URLRequest=new URLRequest(reqstr);
var comunicar:URLLoader=new URLLoader();
comunicar.dataFormat = "VARIABLES";
comunicar.addEventListener(Event.COMPLETE, responseTopTen);
comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
comunicar.load(req);}
import flash.net.URLRequest;
public var f010:String=null;
public var f56:String=null;
public function responseTopTen(e:Event=null) {
for (var t:int=1;t<=10;t++) {
var temp:topEntry=(this.getChildByName("top"+t) as topEntry);
if (temp!=null) temp.visible=false;}
var lod:URLLoader=(e.target as URLLoader);
if (lod!=null) {
var data:Object = JSON.parse(lod.data);
for (var i:int=0;i<data.length;i++) {
var p:Object=data[i];
var entry:topEntry=(this.getChildByName("top"+(i+1)) as topEntry);
if (entry!=null) {
entry.gotoAndStop("normal");
entry.visible=true;
entry.tPuesto.text=p.position.toFixed()+"º";
entry.tPuntos.text=p.puntos.toFixed()+" puntos";
entry.tNombre.text=p.nombre;
entry.tTiempo.text=p.tiempo.toFixed()+"seg.";
if (p.id==this.f29) entry.gotoAndStop("resaltado"); // resaltar
var l:Loader=new Loader();
entry.foto.addChild(l);
entry.foto.scaleX=entry.foto.scaleY=(100/320);
l.load(new URLRequest(p.foto));}}}
stage.addEventListener(MouseEvent.CLICK, f48);
TweenNano.delayedCall(30,f080);}
public const f55:String="/farma/puntos.php";
public var f29:Number=NaN;
public const f005:Number=10;
public const f60:Number=60*1000;
public function f080() {
if (f43==this.f005) this.f020(this.f007);}
public function onXMPData(infoObject:Object):void {}}}