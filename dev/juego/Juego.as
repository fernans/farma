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
	import flash.display.Loader;
	import flash.media.Sound;
	
	
	public class Juego extends MovieClip {
		
		public const E_INIT:Number=1;
		public const E_ESPERA:Number=2;
		public const E_DATOS:Number=3;
		public const E_COMUNICANDO:Number=4;
		public const E_INTRO:Number=5;
		public const E_JUEGO:Number=6;
		public const E_RESPUESTA:Number=7;
		public const E_SOLUCION:Number=8;
		public const E_GAMEOVER:Number=9;
		public const E_SCORES:Number=10;
		public const E_FIN:Number=11;
		
		public var estado:Number=NaN;
		
		// init
		public var so:SharedObject;
		public var server:String="localhost";
		public const pathDatos:String="/farma/check.php";
		public const pathFoto:String="/farma/foto.php";
		public const pathPuntos:String="/farma/puntos.php";
		public const pathTopten:String="/farma/topten.php";
		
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
		public var userNombre:String=null;
		public var userFoto:String=null;
		public var iddleTimer:Timer=null;
		public const iddleTime:Number=60*1000; // 60 segs (en ms)
		
		// intro
		public const VIDEO_INTRO:String="media/intro.mov";
		
		// juego
		public const PREGUNTAS_TOTAL:Number=10;	//preguntas a ahcer en el juego
		public var preguntasTotal:Number=0;
		public var tiempo:Number=0;
		public const ACIERTO:Number=100; // puntos al acierto
		public var puntos:Number=0;
		public var puesto:Number=0;
		public var ultimoAcierto:Boolean=false;
		
		public var preguntasIni:Array=["01.mov",
									   "02.mov",
									   "03.mov",
									   "04.mov",
									   "05.mov"];
		public var respuestasIni:Array=[1,2,3,4,5];
		public var preguntas:Array=["06.mov","07.mov","08.mov","09.mov","10.mov",
									"11.mov","12.mov","13.mov","14.mov","15.mov",
									"16.mov","17.mov","18.mov","19.mov","20.mov",
									"21.mov","22.mov","23.mov","24.mov","25.mov",
									"26.mov","27.mov","28.mov","29.mov","30.mov",
									"31.mov","32.mov","33.mov","34.mov","35.mov",
									"36.mov","37.mov","38.mov","39.mov","40.mov",
									"41.mov","42.mov","43.mov","44.mov","45.mov"];//,
									//"46.mov","47.mov","48.mov",];
		public var respuestas:Array=[6,7,8,9,10,11,12,13,14,1,2,3,4,5,6,
									 7,8,9,10,11,12,13,14,1,2,
									 3,4,5,6,7,8,9,10,11,12,
									 13,14,1,2,3]; //,46,47,48];
		public var preguntasJuego:Array=null;
		public var preguntaActual:String=null;
		public var respuestasJuego:Array=null;
		public var respuestaActual:Number=NaN;
		public var juegoTimer:Timer=null;
		
		// --------------------------------------------------------------------------------------
		
		public function Juego() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		public function init(e:Event) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			stage.scaleMode=StageScaleMode.SHOW_ALL;
			stage.align=""; // center vertical & horizontal.
			
			if (!Capabilities.isDebugger) {
				Mouse.hide();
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
		
		// ---------------------------------------------------------------------------- ENTRAR

		public function entrarEstado(antiguo:Number) {
			trace("=> "+estado);
			switch (estado) {
				case E_INIT:
					so=SharedObject.getLocal("farma","/");
					if (so!=null && so.data.server!=null) fServer.text=so.data.server;
					//bContinuar.label.text="Continuar";
					bContinuar.addEventListener(MouseEvent.CLICK, getServer);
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
					iddleTimer.reset();
					iddleTimer.start();
				break;
				case E_COMUNICANDO:
					noRegistrado.visible=false;
				break;
				case E_INTRO:
					if (ns==null) {
						ns=new NetStream(nc);
						ns.client=this;
						ns.addEventListener(NetStatusEvent.NET_STATUS, netStatus);
						ns.addEventListener(AsyncErrorEvent.ASYNC_ERROR, asyncErrorHandler);
					}
					if (video==null) {
						video=new Video(stage.stageWidth, stage.stageHeight);
						video.attachNetStream(ns);
						this.addChild(video);
					}
					ns.play(VIDEO_INTRO);
				break;
				case E_JUEGO:
					iddleTimer.reset();
					iddleTimer.start();
					if (video==null) {
						video=new Video(stage.stageWidth, stage.stageHeight);
						video.attachNetStream(ns);
						holder.addChild(video);
					}
					tTiempo.text="Tiempo: "+this.tiempo.toFixed();
					if (preguntasTotal==0) { // 1a pregunta
						var ii:Number=Math.floor(Math.random()*preguntasIni.length);
						this.preguntaActual=preguntasIni[ii];
						this.respuestaActual=respuestasIni[ii];
					} else { // 2a, 3a, etc... pregunta
						// repetir pregunta si se agotan todas
						if (preguntasJuego.length==0) {
							preguntasJuego=preguntas.slice();
							respuestasJuego=respuestas.slice();
						}
						// elegir pregunta
						var i:Number=Math.floor(Math.random()*preguntasJuego.length);
						this.preguntaActual=preguntasJuego.splice(i,1)[0];
						this.respuestaActual=respuestasJuego.splice(i,1)[0];
					}
					mensajes.gotoAndStop("neutro");
					ns.play("media/"+preguntaActual);
					// reset botones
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
				case E_RESPUESTA:
					iddleTimer.reset();
					iddleTimer.start();
				break;
				case E_SOLUCION:
					iddleTimer.reset();
					iddleTimer.start();
					trace("solucion:: respuestaActual="+respuestaActual);
					if (b1.tag==respuestaActual) b1.gotoAndStop("acierto");
					if (b2.tag==respuestaActual) b2.gotoAndStop("acierto");
					if (b3.tag==respuestaActual) b3.gotoAndStop("acierto");
					if (b4.tag==respuestaActual) b4.gotoAndStop("acierto");
					if (b5.tag==respuestaActual) b5.gotoAndStop("acierto");
					if (b6.tag==respuestaActual) b6.gotoAndStop("acierto");
					if (b7.tag==respuestaActual) b7.gotoAndStop("acierto");
					if (b8.tag==respuestaActual) b8.gotoAndStop("acierto");
					if (b9.tag==respuestaActual) b9.gotoAndStop("acierto");
					if (b10.tag==respuestaActual) b10.gotoAndStop("acierto");
					if (b11.tag==respuestaActual) b11.gotoAndStop("acierto");
					if (b12.tag==respuestaActual) b12.gotoAndStop("acierto");
					if (b13.tag==respuestaActual) b13.gotoAndStop("acierto");
					if (b14.tag==respuestaActual) b14.gotoAndStop("acierto");
					var s:Sound;
					if (this.ultimoAcierto) {
						trace("acierto");
						mensajes.gotoAndStop("bien");
						s=new SoundWin();
						this.puntos+=this.ACIERTO;
						tPuntos.text="Puntos: "+puntos.toFixed();
					} else {
						mensajes.gotoAndStop("mal");
						s=new SoundLoose();
						trace("error");
					}
					this.preguntasTotal++;
					var destino:Number=this.E_JUEGO;
					if (this.preguntasTotal>=this.PREGUNTAS_TOTAL) destino=this.E_GAMEOVER;
					s.play();
					TweenNano.delayedCall(6,gotoEstado,[destino]);
				break;
				case E_GAMEOVER:
					iddleTimer.stop();
					if (juegoTimer!=null) {
						this.juegoTimer.stop();
						juegoTimer.removeEventListener(TimerEvent.TIMER, juegoTimerTick);
						juegoTimer=null;
					}
					if (ns!=null) ns.pause();
					if (video!=null) {
						//holder.removeChild(video);
						video=null;
					}
					gameOverEnter();
				break;
				case E_SCORES:
					topTen();
				break;
				case E_FIN:
					TweenNano.delayedCall(5,gotoEstado,[this.E_ESPERA]);
				break;
				default:
				break;
			}
		}
		
		// ---------------------------------------------------------------------------- SALIR
		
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
				case E_INTRO:
					if (ns!=null) {
						ns.pause();
					}
					if (video!=null) {
						stage.removeEventListener(MouseEvent.CLICK, avanzarEstado);
						this.removeChild(video);
						video=null;
					}
					// reiniciar juego
					preguntasJuego=preguntas.slice();
					respuestasJuego=respuestas.slice();
					puntos=0;
					preguntasTotal=0;
					tiempo=0;
					if (juegoTimer==null) {
						juegoTimer=new Timer(1000);
						juegoTimer.addEventListener(TimerEvent.TIMER,juegoTimerTick);
					}
					juegoTimer.reset();
					juegoTimer.start();
					ultimoAcierto=false;
					// asignar TAG a los botones
					b1.tag=1; b1.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b2.tag=2; b2.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b3.tag=3; b3.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b4.tag=4; b4.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b5.tag=5; b5.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b6.tag=6; b6.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b7.tag=7; b7.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b8.tag=8; b8.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b9.tag=9; b9.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b10.tag=10; b10.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b11.tag=11; b11.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b12.tag=12; b12.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b13.tag=13; b13.addEventListener(MouseEvent.CLICK, pulsarBoton);
					b14.tag=14; b14.addEventListener(MouseEvent.CLICK, pulsarBoton);
				break;
				case E_JUEGO:
				break;
				case E_RESPUESTA:
				break;
				case E_GAMEOVER:
				break;
				case E_SCORES:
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
			if (juegoTimer!=null) {
				this.juegoTimer.stop();
				juegoTimer.removeEventListener(TimerEvent.TIMER, juegoTimerTick);
				juegoTimer=null;
			}
			if (ns!=null) ns.pause();
			if (video!=null) {
				//holder.removeChild(video);
				video=null;
			}
			this.gotoEstado(this.E_ESPERA);
		}
		
		public function comprobarDatos(e:Event=null) {
			trace("comprobar datos");
			fEmail.background = true;
			fEmail.backgroundColor = 0xFFFFFF;
			if (fEmail.text.length==0) {
				fEmail.backgroundColor = 0xFF5555; 
			} else {
				var vars:URLVariables=new URLVariables();
				vars.email=fEmail.text;
				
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
					userNombre=String(vars.nombre);
					userFoto=String(vars.foto);
					var permitir=Number(vars.permitir);
					trace("id="+userId);
					trace("nm="+userNombre);
					trace("ft="+userFoto);
					trace("pt="+permitir);
					if (!isNaN(userId) && userId>-1) {
						if (permitir>0) {
							// continuar a foto
							this.gotoEstado(this.E_INTRO);
						} else {
							// ya ha jugado... mensaje de error
							yaJugado.visible=true;
							TweenNano.delayedCall(3,this.gotoEstado,[this.E_DATOS]);
						}
					} else {
						// mensaje error
						noRegistrado.visible=true;
						//mensaje.text="Debe registrarse para poder jugar.";
						TweenNano.delayedCall(3,this.gotoEstado,[this.E_DATOS]);
					}
				} else trace("no vars");
			}
		}
		
		public function cancel(e:Event) {
			trace("no response");
			gotoEstado(this.E_ESPERA);
		}
		
		public function pulsarBoton(e:Event=null) {
			if (estado==this.E_RESPUESTA) {
				var b:Holder=(e.target as Holder);
				trace(b.tag);
				ultimoAcierto=(b.tag==respuestaActual);
				b.gotoAndStop("fallo");
				gotoEstado(this.E_SOLUCION);
			}
		}
		
		public function juegoTimerTick(e:Event) {
			if (estado==this.E_JUEGO || this.E_RESPUESTA || this.E_SOLUCION) {
				this.tiempo++;
				tTiempo.text="Tiempo: "+this.tiempo.toFixed();
			} else if (juegoTimer!=null) {
				this.juegoTimer.stop();
				juegoTimer.removeEventListener(TimerEvent.TIMER, juegoTimerTick);
				juegoTimer=null;
			}
		}
		
		public function gameOverEnter() {
			// mostrar nombre, puntos y foto (posicion luego)
			tNombre.text=userNombre;
			tPuntos.text=puntos.toFixed();
			tTiempo.text=tiempo.toFixed();
			var fotoLoad:Loader=new Loader();
			//fotoLoad.scaleX=fotoLoad.scaleY=2;
			foto.addChild(fotoLoad);
			fotoLoad.load(new URLRequest(userFoto));
			trace(userFoto);
			
			// comunicar puntuacion a bbdd (y conocer posicion)
			var vars:URLVariables=new URLVariables();
				vars.id=this.userId;
				vars.puntos=this.puntos;
				vars.tiempo=this.tiempo;
				
				var reqstr:String=this.server+this.pathPuntos;
				var req:URLRequest=new URLRequest(reqstr);
				
				req.data=vars;
				req.method = URLRequestMethod.POST;
				trace(vars.toString());
				
				var comunicar:URLLoader=new URLLoader();
				comunicar.dataFormat = "VARIABLES"; //URLLoaderDataFormat.VARIABLES;
				comunicar.addEventListener(Event.COMPLETE, responsePuntos);
				comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
				
				comunicar.load(req);
		}
		
		public function responsePuntos(e:Event=null) {
			trace("responsePuntos");
			var lod:URLLoader=(e.target as URLLoader);
			if (lod!=null) {
				var vars:URLVariables=new URLVariables(lod.data);
				if (vars!=null) {
					userId=Number(vars.id);
					puesto=Number(vars.puesto);
					trace("id="+userId);
					trace("  #"+puesto);
					tPuesto.text=puesto.toFixed()+"º";
					TweenNano.delayedCall(7,this.gotoEstado,[this.E_SCORES]);
				} else trace("no vars");
			}
		}
		
		public function topTen() {
			// solicitar top ten
				var reqstr:String=this.server+this.pathTopten+"?random="+Math.random().toFixed(10);
				var req:URLRequest=new URLRequest(reqstr);
				
				var comunicar:URLLoader=new URLLoader();
				comunicar.dataFormat = "VARIABLES"; //URLLoaderDataFormat.VARIABLES;
				comunicar.addEventListener(Event.COMPLETE, responseTopTen);
				comunicar.addEventListener(IOErrorEvent.IO_ERROR, cancel);
				
				comunicar.load(req);
		}
		
		public function responseTopTen(e:Event=null) {
			trace("responseTopTen");
			// ocultar (inicialmente) la tabla
			for (var t:int=1;t<=10;t++) {
				var temp:topEntry=(this.getChildByName("top"+t) as topEntry);
				if (temp!=null) temp.visible=false;
			}
			// leer top ten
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
						if (p.id==this.userId) entry.gotoAndStop("resaltado"); // resaltar
						var l:Loader=new Loader();
						entry.foto.addChild(l);
						entry.foto.scaleX=entry.foto.scaleY=(100/320);
						l.load(new URLRequest(p.foto));
					}
				}
			}
			stage.addEventListener(MouseEvent.CLICK, avanzarEstado);
			TweenNano.delayedCall(30,salirTopTen);
		}
		
		public function salirTopTen() {
			// a los 30"
			// si aun estoy en Topten (E_SCORES), salto a pantalla fin
			if (estado==this.E_SCORES) this.gotoEstado(this.E_FIN);
			// si no... ignoro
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
					if (ns!=null) {
						if (estado==this.E_ESPERA) {
							if (espera_siguiente>=espera_videos_cortos) {
								espera_siguiente=0;
								ns.play(this.VIDEO_LARGO);
							} else {
								espera_siguiente++;
								ns.play(this.VIDEO_CORTO);
							}
						} else if (estado==this.E_INTRO) {
							gotoEstado(this.E_JUEGO);
						} else if (estado==this.E_JUEGO) {
							gotoEstado(this.E_RESPUESTA);
						}
					}
					
				break;  
			}  
		} 
		// ================================================= METADATAS ===============================

		
	}
	
}
