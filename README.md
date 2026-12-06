# ShackLink

**Controla tu cuarto de radio o escucha tu receptor SDR desde cualquier lugar, sin tocar el router y sin contratar IP fija.**

ShackLink conecta el ordenador de tu cuarto de radio con tu portátil o PC de viaje de forma privada y cifrada. Funciona aunque tu estación esté conectada mediante un router doméstico normal o una tarjeta móvil 4G/5G.

---

## ¿Qué puedes hacer con ShackLink?

* **Operar tu cuarto de radio a distancia:** abre la pantalla completa de tu PC del cuarto de radio en tu portátil (Escritorio Remoto) y maneja tus programas habituales (WSJT-X, Ham Radio Deluxe, flrig, N1MM, logbook...) como si estuvieras sentado frente a la emisora.
* **Escuchar tu receptor SDR remoto:** conéctate a tu receptor **OpenWebRX+** o **SpyServer** instalado en el campo o en una Raspberry Pi con conexión móvil 4G/5G, sin abrir ni un solo puerto.
* **Enlazar nodos Packet y voz digital:** conecta nodos **LinBPQ**, hotspots **Pi-Star / WPSD** o pasarelas **DVSwitch** de forma segura sin depender de DNS dinámicos.

---

## Paso 1: Descarga el programa

Descarga el archivo correspondiente a tu ordenador en **[Releases → v1.1.1](../../releases/latest)**:

* **Para Windows (recomendado — con ventana y botones):**
  Descarga **`shacklink-gui-windows-amd64.exe`**. No requiere instalación: haz doble clic para abrirlo.
* **Para Linux de escritorio (con ventana y botones):**
  Descarga **`shacklink-gui-linux-amd64`**.
* **Para Raspberry Pi (uso 24/7 sin pantalla):**
  Descarga **`shacklink-rpi-arm64`** (Raspberry Pi 3, 4 o 5) o **`shacklink-rpi-armv7`** (Raspberry Pi 2/3 antigua).

---

## Paso 2: Configuración en 3 minutos (sin consola)

Para funcionar, ShackLink distingue dos papeles muy sencillos:
1. **Estación:** el ordenador que se queda encendido junto a tu emisora o receptor SDR.
2. **Cliente:** el portátil o PC desde el que te conectas cuando estás fuera de casa.

### A) En el ordenador del cuarto de radio (Estación)
1. Abre **`shacklink-gui-windows-amd64.exe`**.
2. **Activa tu indicativo:** escribe tu indicativo (por ejemplo, `EA2NN`) y pulsa en verificar. Recibirás un código por correo electrónico (usando tu email registrado en **HamQTH**) o por radio/correo **Winlink** (`TU_INDICATIVO@winlink.org`). Al confirmar el código, recibirás **1 GB gratuito** para probarlo.
3. **Inicia la Estación:** pulsa el botón para arrancar en modo **Estación**.
4. **Genera el código de enlace:** pulsa en **Generar código de emparejamiento**. Te aparecerá un texto/código válido durante 5 minutos para vincular tu portátil.

### B) En tu portátil de viaje (Cliente)
1. Abre **`shacklink-gui-windows-amd64.exe`** en tu portátil.
2. **Vincula tu estación:** pega el código de emparejamiento generado en el paso anterior y ponle un nombre fácil (por ejemplo, *"Shack Casa"*). Solo tendrás que hacer esto una vez.
3. **Conecta:** selecciona tu estación, elige el perfil **Shack** (para cuarto de radio) o **SDR** (para receptor) y pulsa **Conectar**.

### C) Abre tus programas habituales
Una vez conectado, ShackLink crea un puente directo en tu propio portátil (`127.0.0.1`):

* **Para ver la pantalla de tu PC del cuarto de radio:** abre el programa **Conexión a Escritorio Remoto** que viene incluido en Windows, escribe **`127.0.0.1:13389`** y pulsa Conectar.
* **Para escuchar tu OpenWebRX+ remoto:** abre tu navegador web (Chrome, Firefox, Edge) y entra en **`http://127.0.0.1:18073`**.
* **Para conectar SpyServer (SDR#):** pon la dirección **`127.0.0.1:15555`**.
* **Para control de emisora (Hamlib CAT):** apunta tu programa a **`127.0.0.1:14532`**.

---

## Datos gratuitos y bonos sin caducidad

* **1 GB gratuito de bienvenida** al validar tu indicativo (sin tarjeta ni compromisos).
* **Solo cuenta lo que recibes:** el contador únicamente descuenta los datos que bajan desde tu estación hacia tu portátil (imagen de pantalla o audio SDR). Mover el dial o pulsar PTT apenas gasta unos kilobytes.
* **Los bonos no caducan nunca:** si agotas el gigabyte gratuito, puedes recargar saldo asociado directamente a tu indicativo en **[ea2nn.com/shacklink/](https://ea2nn.com/shacklink/)**:
  * **Bono QRP (50 GB):** 5 €
  * **Bono Estación Base (150 GB):** 12 €
  * **Bono Radioclub / BBS (400 GB):** 25 €

---

## Guías avanzadas (Wiki)

Si quieres dejar tu estación arrancando sola tras un corte de luz o configurar enlaces digitales avanzados, consulta nuestras guías paso a paso:

* **[Cómo dejar ShackLink funcionando 24/7 en Windows al encender el PC](../../wiki/Windows-Servicio-24x7)**
* **[Cómo instalar ShackLink 24/7 en una Raspberry Pi o Linux](../../wiki/RaspberryPi-Linux-24x7)**
* **[Lista completa de perfiles y puertos (Packet AX.25, Pi-Star, DVSwitch)](../../wiki/Perfiles-y-Puertos)**
* **[Preguntas frecuentes y solución de dudas](../../wiki/FAQ)**

---

Desarrollado por **Iván (EA2NN)** y **Casillas Radio Club (EA4RKC)** · *73!*
