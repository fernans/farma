package  {
import flash.display.MovieClip;
public class f001 extends MovieClip {
import flash.media.Camera;
import flash.net.NetConnection;
import flash.events.KeyboardEvent;
public const f16:Number=60*1000;
public const f03:Number=5;
public function f14(e:Object=null) {
if (f29<f35) TweenNano.delayedCall(0.1,f07,[f29+1]); else TweenNano.delayedCall(0.1,f07,[f13]);}
public function f04(e:Event) {
removeEventListener(Event.ADDED_TO_STAGE, f04);
stage.scaleMode=StageScaleMode.SHOW_ALL;
stage.align="";
if (!Capabilities.isDebugger) {
stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;}
stage.addEventListener(KeyboardEvent.KEY_DOWN, f27);
f07(this.f01);}
import flash.utils.ByteArray;
import flash.net.SharedObject;
public function f27(e:KeyboardEvent=null) {
if (f12!=null) {
f12.reset();
f12.start();}}
public const f35:Number=6;
public const f32:String="media/corto.mov";
public var f28:Camera=null;
public function f37(e:Event=null) {
if (f12!=null) {
f12.stop();}
this.f07(this.f13);}
import flash.ui.Keyboard;
import flash.events.AsyncErrorEvent;
import flash.ui.Mouse;
public var f12:Timer=null;
public const f02:Number=3;
public function f001() {
addEventListener(Event.ADDED_TO_STAGE, f04);}
public const f33:String="/farma/registro.php";
public const f10:Number=4;
import flash.net.URLLoaderDataFormat;
import flash.events.Event;
public var f23:String="localhost";
public function f26(antiguo:Number) {
switch (f29) {
case f01:
f15=SharedObject.getLocal("farma","/");
if (f15!=null && f15.data.f23!=null) fServer.text=f15.data.f23;
bContinuar.addEventListener(MouseEvent.CLICK, f24);
if (f28==null) {
f28=Camera.getCamera();
f28.setMode(1280,960,30,true);}
break;
case f13:
if (f25==null) {
f25=new NetConnection();
f25.connect(null);}
if (f22==null) {
f22=new NetStream(f25);
f22.client=this;
f22.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
f22.addEventListener(AsyncErrorEvent.ASYNC_ERROR, f17);}
if (f11==null) {
f11=new Video(stage.stageWidth, stage.stageHeight);
f11.attachNetStream(f22);
addChild(f11);
stage.addEventListener(MouseEvent.CLICK, f14);}
f22.play(f32);
break;
case f02:
f05=NaN;
bContinuar.addEventListener(MouseEvent.CLICK, f41);
if (f12==null) {
f12=new Timer(this.f16);
f12.addEventListener(TimerEvent.TIMER, f37);}
f12.start();
break;
case f10:
yaRegistrado.visible=false;
break;
case f03:
bContinuar.addEventListener(MouseEvent.CLICK, f40);
if (f11==null) {
f11=new Video(640,480);
f11.attachCamera(this.f28);
holder.addChild(f11);}
f12.start();
break;
case f35:
TweenNano.delayedCall(3,f07,[this.f13]);
break;
default:
break;}}
public function f07(e:Number=NaN) {
if (isNaN(e)) return;
f36(e);
var antiguo:Number=f29;
f29=e;
gotoAndStop(f29);
f26(antiguo);}
import flash.utils.Timer;
import flash.events.NetStatusEvent;
import flash.events.TimerEvent;
public var f22:NetStream=null;
public const f01:Number=1;
import com.adobe.images.JPGEncoder;
import flash.display.StageScaleMode;
import flash.net.URLLoader;
import flash.system.Capabilities;
public var f25:NetConnection=null;
public function f24(e:Event=null) {
if (fServer.text.length>0) {
this.f23="http://"+fServer.text;
if (f15!=null ) {f15.data.f23=fServer.text;f15.flush()};
this.f14();}}
public function f38() {
var bd:BitmapData=new BitmapData(320,240,false);
var mat:Matrix=new Matrix();
mat.scale(320/f11.width,240/f11.height);
bd.draw(f11,mat);
var jpgEncoder:JPGEncoder=new JPGEncoder(90);
var imgBA:ByteArray=jpgEncoder.encode(bd);
var reqstr:String=this.f23+this.f30+"?id="+f05;
var f20:URLRequest = new URLRequest(reqstr);		
var f39:URLRequestHeader = new URLRequestHeader("Content-type","application/octet-stream");
f20.requestHeaders.push(f39);
f20.method = URLRequestMethod.POST;
f20.data = imgBA;
var f19:URLLoader;
f19= new URLLoader();
f19.addEventListener(Event.COMPLETE, f18);
f19.load(f20);}
import flash.net.URLRequestHeader;
import flash.net.URLVariables;
import flash.display.BitmapData;
public function f41(e:Event=null) {
var completo:Boolean=true;
fNombre.background = false;
fApellidos.background = false;
fFarmacia.background = false;
fDireccion.background = false;
fCiudad.background = false;
fEmail.background = false;
fTelefono.background = false;
fNombre.backgroundColor = 0xFFFFFF;
fApellidos.backgroundColor = 0xFFFFFF;
fFarmacia.backgroundColor = 0xFFFFFF;
fDireccion.backgroundColor = 0xFFFFFF;
fCiudad.backgroundColor = 0xFFFFFF;
fEmail.backgroundColor = 0xFFFFFF;
fTelefono.backgroundColor = 0xFFFFFF;
if (fNombre.text.length==0) {
fNombre.backgroundColor = 0xFF5555; 
fNombre.background = true;
completo=false;}
if (fApellidos.text.length==0) {
fApellidos.backgroundColor = 0xFF5555; 
fApellidos.background = true;
completo=false;}
if (fFarmacia.text.length==0) {
fFarmacia.backgroundColor = 0xFF5555; 
fFarmacia.background = true;
completo=false;}
if (fDireccion.text.length==0) {
fDireccion.backgroundColor = 0xFF5555; 
fDireccion.background = true;
completo=false;}
if (fCiudad.text.length==0) {
fCiudad.backgroundColor = 0xFF5555;
fCiudad.background = true;
completo=false;}
if (fEmail.text.length==0) {
fEmail.backgroundColor = 0xFF5555; 
fEmail.background = true;
completo=false;}
if (fTelefono.text.length==0) {
fTelefono.backgroundColor = 0xFF5555;
fTelefono.background = true;
completo=false;}
if (completo) {
var vars:URLVariables=new URLVariables();
vars.nombre=fNombre.text;
vars.apellidos=fApellidos.text;
vars.farmacia=fFarmacia.text;
vars.direccion=fDireccion.text;
vars.ciudad=fCiudad.text;
vars.email=fEmail.text;
vars.telefono=fTelefono.text;
var reqstr:String=this.f23+this.f33;
var req:URLRequest=new URLRequest(reqstr);
req.data=vars;
req.method = URLRequestMethod.POST;
var f09:URLLoader=new URLLoader();
f09.dataFormat = "VARIABLES";
f09.addEventListener(Event.COMPLETE, f08);
f09.addEventListener(IOErrorEvent.IO_ERROR, f06);
f07(this.f10);
f09.load(req);}}
public const f30:String="/farma/foto.php";
public var f11:Video=null;
import flash.geom.Matrix;
public function onMetaData(newMeta:Object):void {}
public function onPlayStatus(status:Object):void {}
public function f08(e:Event) {
var lod:URLLoader=(e.target as URLLoader);
if (lod!=null) {
var vars:URLVariables=new URLVariables(lod.data);
if (vars!=null) {
f05=Number(vars.id);
if (!isNaN(f05) && f05>-1) {
this.f07(this.f03);
} else {
yaRegistrado.visible=true;
TweenNano.delayedCall(3,this.f07,[this.f02]);}}}}
import flash.display.StageDisplayState;
import com.greensock.TweenNano;
public function f06(e:Event) {
f07(this.f13);}
public const f34:String="media/largo.mov";
public const f13:Number=2;
import flash.net.URLRequest;
import flash.events.MouseEvent;
import flash.events.IOErrorEvent;
public var f21:Number=1;
public var f31:Number=5;
public function f40(e:Event=null) {
f12.stop();
if (!isNaN(f05) && f05>-1) {
if (f11!=null) {
bContinuar.visible=false;
TweenNano.delayedCall(0.1, f38);}} else f14();}
public function f36(nuevo:Number) {
switch (f29) {
case f01:
break;
case f13:
if (f11!=null) {
stage.removeEventListener(MouseEvent.CLICK, f14);
this.removeChild(f11);
f11=null;}
if (f22!=null) {
f22.pause();
f22.removeEventListener(NetStatusEvent.NET_STATUS, netStatus);
f22.removeEventListener(AsyncErrorEvent.ASYNC_ERROR, f17);
f22=null;}
break;
case f02:
f12.stop();
break;
case f03:
f12.stop();
if (f11!=null) {
holder.removeChild(f11);
f11=null;}
break;
case f35:
break;
default:
break;}}
public var f05:Number=NaN;
public var f29:Number=NaN;
public var f15:SharedObject;
public function f18(event:Event) {
var dataStr:String = event.currentTarget.data.toString();
var resultVars:URLVariables = new URLVariables();
resultVars.decode(dataStr);
f14();}
public function onXMPData(infoObject:Object):void {}
function f17(event:AsyncErrorEvent):void {}
import flash.net.URLRequestMethod;
import flash.media.Video;
import flash.net.NetStream;
function netStatus(event:NetStatusEvent):void  { 
switch(event.info.code){  
case "NetStream.Play.Stop":
var f22:NetStream=(event.target as NetStream);
if (f22!=null && f29==this.f13) {
if (f21>=f31) {
f21=0;
f22.play(this.f34);
} else {
f21++;
f22.play(this.f32);}}
break;}}}}