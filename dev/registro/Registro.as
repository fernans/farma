package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.media.Video;
	import flash.net.NetStream;
	import flash.net.NetConnection;
	import flash.events.KeyboardEvent;
	import flash.events.MouseEvent;
	import flash.ui.Keyboard;
	import flash.events.NetStatusEvent;
	import flash.events.AsyncErrorEvent;
	import flash.display.StageScaleMode;
	import flash.system.Capabilities;
	import flash.ui.Mouse;
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	import flash.events.IOErrorEvent;
	import flash.display.StageDisplayState;
	import com.greensock.TweenNano;
	import flash.net.URLLoaderDataFormat;
	import flash.net.URLRequestMethod;
	import flash.net.URLRequestHeader;
	import flash.net.URLVariables;
	import flash.net.SharedObject;
	import flash.utils.Timer;
	import flash.events.TimerEvent;
	import flash.media.Camera;
	import flash.display.BitmapData;
	import flash.utils.ByteArray;
	import com.adobe.images.JPGEncoder;
	import flash.geom.Matrix;
	
	
	public class Registro extends MovieClip {
		
		public const E_INIT:Number=1;
		public const E_ESPERA:Number=2;
		public const E_DATOS:Number=3;
		public const E_COMUNICANDO:Number=4;
		public const E_FOTO:Number=5;
		public const E_FIN:Number=6;
		
		public var estado:Number=NaN;
		
		// init
		public var so:SharedObject;
		public var server:String="localhost";
		public const pathDatos:String="/farma/registro.php";
		public const pathFoto:String="/farma/foto.php";
		
		// espera
		public var video:Video=null;
		public var ns:NetStream=null;
		public var nc:NetConnection=null;
		public const VIDEO_CORTO:String="media/corto.mov";
		public const VIDEO_LARGO:String="media/largo.mov";
		public var espera_siguiente:Number=1;
		public var espera_videos_cortos:Number=5;
		
		// datos
		public var userId:Number=NaN;
		public var iddleTimer:Timer=null;
		public const iddleTime:Number=60*1000; // 10 segs (en ms)
		
		// foto
		public var camera:Camera=null;
		
		// --------------------------------------------------------------------------------------
		
		public function Registro() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			stage.scaleMode=StageScaleMode.SHOW_ALL;
			stage.align=""; // center vertical & horizontal.
			
			if (!Capabilities.isDebugger) {
				//Mouse.hide();
				stage.displayState=StageDisplayState.FULL_SCREEN_INTERACTIVE;
			}
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN, key);
			
			gotoEstado(this.E_INIT);
		}
		
		// --------------------------------------------------------------------------------------
		
		public function key(e:KeyboardEvent=null) {
			/*
			if (e.keyCode==Keyboard.SPACE) {
				avanzarEstado();
			}
			//*/
			if (iddleTimer!=null) {
				iddleTimer.reset();
				iddleTimer.start();
			}
		}
		
		// --------------------------------------------------------------------------------------
		
		public function avanzarEstado(e:Object=null) {
			if (estado<E_FIN) TweenNano.delayedCall(0.1,gotoEstado,[estado+1]); else TweenNano.delayedCall(0.1,gotoEstado,[E_ESPERA]);
		}
		
		public function gotoEstado(e:Number=NaN) {
			if (isNaN(e)) return;
			salirEstado(e); // sabiendo el nuevo
			var antiguo:Number=estado;
			estado=e;
			gotoAndStop(estado);
			entrarEstado(antiguo); // sabiendo el antiguo
		}
		

		public function entrarEstado(antiguo:Number) {
			trace("=> "+estado);
			switch (estado) {
				case E_INIT:
					so=SharedObject.getLocal("farma","/");
					if (so!=null && so.data.server!=null) fServer.text=so.data.server;
					//bContinuar.label.text="Continuar";
					bContinuar.addEventListener(MouseEvent.CLICK, getServer);
					if (camera==null) {
						camera=Camera.getCamera();
						camera.setMode(1280,960,30,true);
					}
				break;
				case E_ESPERA:
					if (nc==null) {
						nc=new NetConnection();
						nc.connect(null);
					}
					if (ns==null) {
						ns=new NetStream(nc);
						ns.client=this;
						ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
						ns.addEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
					}
					if (video==null) {
						video=new Video(stage.stageWidth, stage.stageHeight);
						video.attachNetStream(ns);
						addChild(video);
						stage.addEventListener(MouseEvent.CLICK, avanzarEstado);
					}
					ns.play(VIDEO_CORTO);
				break;
				case E_DATOS:
					userId=NaN;
					//bContinuar.label.text="Continuar";
					bContinuar.addEventListener(MouseEvent.CLICK, comprobarDatos);
					if (iddleTimer==null) {
						iddleTimer=new Timer(this.iddleTime);
						iddleTimer.addEventListener(TimerEvent.TIMER, iddleTimeOver);
					}
					iddleTimer.start();
				break;
				case E_COMUNICANDO:
					yaRegistrado.visible=false;
				break;
				case E_FOTO:
					//bContinuar.label.text="Capturar";
					bContinuar.addEventListener(MouseEvent.CLICK, enviarFoto);
					if (video==null) {
						video=new Video(640,480); //stage.stageWidth, stage.stageHeight);
						video.attachCamera(this.camera);
						holder.addChild(video);
						//stage.addEventListener(MouseEvent.CLICK, enviarFoto);
					}
					iddleTimer.start();
				break;
				case E_FIN:
					TweenNano.delayedCall(3,gotoEstado,[this.E_ESPERA]);
				break;
				default:
				break;
			}
		}
		
		public function salirEstado(nuevo:Number) {
			switch (estado) {
				case E_INIT:
				break;
				case E_ESPERA:
					if (video!=null) {
						stage.removeEventListener(MouseEvent.CLICK, avanzarEstado);
						this.removeChild(video);
						video=null;
					}
					if (ns!=null) {
						ns.pause();
						ns.removeEventListener(NetStatusEvent.NET_STATUS, netStatus);
						ns.removeEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
						ns=null;
					}
				break;
				case E_DATOS:
					iddleTimer.stop();
				break;
				case E_FOTO:
					iddleTimer.stop();
					if (video!=null) {
						//stage.removeEventListener(MouseEvent.CLICK, enviarFoto);
						holder.removeChild(video);
						video=null;
					}
				break;
				case E_FIN:
				break;
				default:
				break;
			}
		}
		
		// --------------------------------------------------------------------------------------
		
		public function getServer(e:Event=null) {
			if (fServer.text.length>0) {
				this.server="http://"+fServer.text;
				if (so!=null ) {so.data.server=fServer.text;so.flush()};
				this.avanzarEstado();
			}
		}
		
		public function iddleTimeOver(e:Event=null) {
			if (iddleTimer!=null) {
				iddleTimer.stop();
			}
			this.gotoEstado(this.E_ESPERA);
		}
		
		public function comprobarDatos(e:Event=null) {
			trace("comprobar datos");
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
				completo=false;
			}
			if (fApellidos.text.length==0) {
				fApellidos.backgroundColor = 0xFF5555; 
				fApellidos.background = true;
				completo=false;
			}
			if (fFarmacia.text.length==0) {
				fFarmacia.backgroundColor = 0xFF5555; 
				fFarmacia.background = true;
				completo=false;
			}
			if (fDireccion.text.length==0) {
				fDireccion.backgroundColor = 0xFF5555; 
				fDireccion.background = true;
				completo=false;
			}
			if (fCiudad.text.length==0) {
				fCiudad.backgroundColor = 0xFF5555;
				fCiudad.background = true;
				completo=false;
			}
			if (fEmail.text.length==0) {
				fEmail.backgroundColor = 0xFF5555; 
				fEmail.background = true;
				completo=false;
			}
			if (fTelefono.text.length==0) {
				fTelefono.backgroundColor = 0xFF5555;
				fTelefono.background = true;
				completo=false;
			}
			if (completo) {
				var vars:URLVariables=new URLVariables();
				vars.nombre=fNombre.text;
				vars.apellidos=fApellidos.text;
				vars.farmacia=fFarmacia.text;
				vars.direccion=fDireccion.text;
				vars.ciudad=fCiudad.text;
				vars.email=fEmail.text;
				vars.telefono=fTelefono.text;
				
				var reqstr:String=this.server+this.pathDatos;
				var req:URLRequest=new URLRequest(reqstr);
				
				req.data=vars;
				req.method = URLRequestMethod.POST;
				trace(vars.toString());
				
				var comunicar:URLLoader=new URLLoader();
				comunicar.dataFormat = "VARIABLES"; //URLLoaderDataFormat.VARIABLES;
				comunicar.addEventListener(Event.COMPLETE, response);
				comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
				
				gotoEstado(this.E_COMUNICANDO);
				comunicar.load(req);
			}
		}
		
		public function response(e:Event) {
			trace("response");
			var lod:URLLoader=(e.target as URLLoader);
			if (lod!=null) {
				var vars:URLVariables=new URLVariables(lod.data);
				if (vars!=null) {
					userId=Number(vars.id);
					trace("id="+userId);
					if (!isNaN(userId) && userId>-1) {
						// continuar a foto
						this.gotoEstado(this.E_FOTO);
					} else {
						// mensaje error
						yaRegistrado.visible=true;
						//mensaje.text="Ya existe un usuario registrado con estos datos.";
						TweenNano.delayedCall(3,this.gotoEstado,[this.E_DATOS]);
					}
				} else trace("no vars");
			}
		}
		
		public function cancel(e:Event) {
			trace("no response");
			gotoEstado(this.E_ESPERA);
		}
		
		public function enviarFoto(e:Event=null) {
			iddleTimer.stop();
			if (!isNaN(userId) && userId>-1) {
				if (video!=null) {
					bContinuar.visible=false;
					
					TweenNano.delayedCall(0.1, postEnviarFoto);
				}
			} else avanzarEstado();
		}
		
		public function postEnviarFoto() {
			var bd:BitmapData=new BitmapData(320,240,false);
			var mat:Matrix=new Matrix();
			mat.scale(320/video.width,240/video.height);
			bd.draw(video,mat);
			
			var jpgEncoder:JPGEncoder=new JPGEncoder(90);
			var imgBA:ByteArray=jpgEncoder.encode(bd);
		
			var reqstr:String=this.server+this.pathFoto+"?id="+userId;
			var sendReq:URLRequest = new URLRequest(reqstr);
			
			var sendHeader:URLRequestHeader = new URLRequestHeader("Content-type","application/octet-stream");
			sendReq.requestHeaders.push(sendHeader);
			sendReq.method = URLRequestMethod.POST;
			sendReq.data = imgBA;
		 
			var sendLoader:URLLoader;
			sendLoader = new URLLoader();
			sendLoader.addEventListener(Event.COMPLETE, imageSentHandler);
			sendLoader.load(sendReq);
		}
		
		public function imageSentHandler(event:Event) {
			var dataStr:String = event.currentTarget.data.toString();
			var resultVars:URLVariables = new URLVariables();
			resultVars.decode(dataStr);
			trace("http://" + resultVars.base + "/" + resultVars.filename);
			
			avanzarEstado();
		}
		
		
		// ================================================= METADATAS ===============================
		public function onXMPData(infoObject:Object):void {}
		function asyncErrorHandler(event:AsyncErrorEvent):void {
			trace("asyncErrorHandler: "+event.text);  // this will handle any errors with video playback  
		}
		public function onMetaData(newMeta:Object):void {  
			//trace("Metadata: duration=" + newMeta.duration + " width=" + newMeta.width + " height=" + newMeta.height + " framerate=" + newMeta.framerate);  // traces what it says  
			//duration = newMeta.duration;  // set the duration variable to the newMeta's duration 
			//if (this.activeVideo1) {
			//	TweenNano.to(holder2,currentEstado.fadeTime,{delay:0.2,alpha:0,onUpdate:fadeAudio});
			//} else {
			//	TweenNano.to(holder2,currentEstado.fadeTime,{delay:0.2,alpha:1,onUpdate:fadeAudio});
			//}
		}
		public function onPlayStatus(status:Object):void {}
		function netStatus(event:NetStatusEvent):void  { 
			//trace(event.info.code);  // this will handle any events that are fired when the video is playing back  
			switch(event.info.code)  //  switch statement to handle the various events with the NetConnection  
			{  
				/*
				case "NetStream.Buffer.Full":  //  when our buffer is full fire the code below  
					//ns.bufferTime = 10;  // set buffer time to 10 seconds  
					//Tweener.addTween(videoPreloader, {alpha:0, time:.3});  // tween videoPreloaders alpha to 0  
					if (this.activeVideo1) {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:0,onUpdate:fadeAudio});
					} else {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:1,onUpdate:fadeAudio});
					}
				break;  
				/*
				case "NetStream.Buffer.Empty":  //  when our buffer is empty fire the code below  
					ns.bufferTime = 10;  // set buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  // tween videoPreloaders alpha to 1  
				break;  
				/*
				case "NetStream.Play.Start":  //  when our video starts playing we fire the code below  
					if (this.activeVideo1) {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:0,onUpdate:fadeAudio});
					} else {
						TweenNano.to(holder2,currentEstado.fadeTime,{delay:0,alpha:1,onUpdate:fadeAudio});
					}
				break; 
				/*
				case "NetStream.Seek.Notify":  // when you seek with the scrubber it sends a notify signal of the time  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Seek.InvalidTime":  // when you release the scrubber ahead of the video that has been loaded, you get this error.  it will jump you back to the last frame that has been loaded  
					ns.bufferTime = 10;  // set the buffer time to 10 seconds  
					Tweener.addTween(videoPreloader, {alpha:1, time:.3});  //  tween videoPreloaders alpha to 1  
				break;  
				case "NetStream.Buffer.Flush":
					if (tns==ns1) this.flushed1=true;
					if (tns==ns2) this.flushed2=true;
				break;
				//*/
				case "NetStream.Play.Stop":  // when you reach the end of the video  
					var ns:NetStream=(event.target as NetStream);
					if (ns!=null && estado==this.E_ESPERA) {
						if (espera_siguiente>=espera_videos_cortos) {
							espera_siguiente=0;
							ns.play(this.VIDEO_LARGO);
						} else {
							espera_siguiente++;
							ns.play(this.VIDEO_CORTO);
						}
					}
					
				break;  
			}  
		} 
		// ================================================= METADATAS ===============================

		
	}
	
}
