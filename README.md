# farma (Flash / PHP pharmacy quiz kiosk)

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

`farma` is a full-screen ActionScript 3 trivia kiosk for pharmacies: visitors register with their details and a webcam photo, answer ten timed multiple-choice questions, and see their position in a top-ten scoreboard. The repository includes the AS3 sources and FLA authoring files, compiled SWF/EXE builds, the PHP endpoints, the MySQL schema, media assets and the third-party libraries used by the clients.

For security reasons, some parts of the project may have been edited or removed. This audit found no keygens, cracks, serial numbers, private certificates/keys or obvious passwords, and no source files were modified. Third-party headers, libraries and bundled installers are preserved.

## Requirements / How to run

- PHP 5.4 or later with MySQLi and a MySQL 5.6+ server (the original dump reports PHP 5.4.12 / MySQL 5.6.12).
- A web server exposing the project at `/farma/`: the AS3 clients hard-code `/farma/check.php`, `/farma/registro.php`, `/farma/foto.php`, `/farma/puntos.php` and `/farma/topten.php`.
- Create a MySQL database named `farma` and import `farma.sql`. Adjust `connect.php` to your local database settings; the shipped example uses `localhost`, user `root` and no password.
- ActionScript 3 / Flash Player 11+ and Adobe Flash Professional (or a compatible FLA publisher) to edit `dev/juego/juego.fla` and `dev/registro/registro.fla`.
- `as3corelib.swc` (`JPGEncoder`) and GreenSock `greensock.swc` (`TweenNano`) are the bundled third-party libraries.
- At startup, enter the server host in the `fServer` field of either Flash client; the client prepends `http://`.
- `dev/juego/juego.html` is the browser wrapper for `juego.swf`; `exes/juego.exe` and `exes/registro.exe` are the packaged Windows builds. Keep the `media/` folders next to their SWF/EXE so the videos play.
- The registration screen uses the webcam (`Camera.getCamera()`); run the desktop builds on Windows with a camera and Flash Player camera permission granted. Sample participant photos are in `fotos/`.
- All assets are included in the repository (the largest individual file is about 9.2 MB), so no additional Release download is required.

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for any errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# farma (kiosco de preguntas Flash / PHP para farmacias)

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

`farma` es un kiosco de preguntas a pantalla completa en ActionScript 3 para farmacias: los visitantes se registran con sus datos y una foto de webcam, responden diez preguntas cronometradas y consultan su posición en una clasificación de los diez mejores. El repositorio incluye las fuentes AS3 y los archivos FLA de autoría, las compilaciones SWF/EXE, los endpoints PHP, el esquema MySQL, los recursos multimedia y las librerías de terceros que usan los clientes.

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. Esta auditoría no encontró keygens, cracks, números de serie, certificados/claves privadas ni contraseñas evidentes, y no se modificó ningún archivo de código. Se conservan las cabeceras de terceros, las librerías y los instaladores incluidos.

## Requisitos / Cómo ejecutar

- PHP 5.4 o posterior con MySQLi y un servidor MySQL 5.6 o superior (el volcado original indica PHP 5.4.12 / MySQL 5.6.12).
- Un servidor web que publique el proyecto en `/farma/`: los clientes AS3 usan rutas fijas `/farma/check.php`, `/farma/registro.php`, `/farma/foto.php`, `/farma/puntos.php` y `/farma/topten.php`.
- Crear una base de datos MySQL llamada `farma` e importar `farma.sql`. Ajustar `connect.php` a la configuración local; el ejemplo incluido usa `localhost`, usuario `root` y sin contraseña.
- ActionScript 3 / Flash Player 11 o posterior y Adobe Flash Professional (o un publicador FLA compatible) para editar `dev/juego/juego.fla` y `dev/registro/registro.fla`.
- `as3corelib.swc` (`JPGEncoder`) y GreenSock `greensock.swc` (`TweenNano`) son las librerías de terceros incluidas.
- Al iniciar, introducir el host del servidor en el campo `fServer` de cualquiera de los clientes Flash; el cliente añade `http://` delante.
- `dev/juego/juego.html` es el envoltorio HTML de `juego.swf`; `exes/juego.exe` y `exes/registro.exe` son las compilaciones empaquetadas para Windows. Las carpetas `media/` deben permanecer junto a su SWF/EXE para que se reproduzcan los vídeos.
- La pantalla de registro usa la webcam (`Camera.getCamera()`); ejecutar las compilaciones de escritorio en Windows con cámara y permiso de cámara concedido a Flash Player. Las fotos de ejemplo de participantes están en `fotos/`.
- Todos los recursos están incluidos en el repositorio (el archivo individual más grande tiene unos 9,2 MB), por lo que no hace falta descargar ningún Release adicional.

## Aviso

El software se proporciona «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad alguna por los errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
