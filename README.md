# ShackLink

**Controla tu cuarto de radio o escucha tu receptor SDR desde cualquier lugar, sin tocar el router y sin contratar IP fija.**

ShackLink conecta el ordenador de tu cuarto de radio con tu portátil o PC de viaje de forma privada, cifrada y estable. Funciona aunque tu estación esté tras un router doméstico normal o una conexión móvil 4G/5G (CGNAT), manteniendo sesiones largas (SDR, SSTV, WEFAX, WSJT-X) gracias a 3 rutas simultáneas con conmutación automática.

---

## ¿Qué puedes hacer con ShackLink?

* **Operar tu cuarto de radio a distancia:** abre la pantalla completa de tu PC del cuarto de radio en tu portátil (Escritorio Remoto) y maneja tus programas habituales (WSJT-X, Ham Radio Deluxe, flrig, N1MM, logbook...) como si estuvieras sentado frente a la emisora.
* **Escuchar tu receptor SDR remoto:** conéctate a tu receptor **OpenWebRX+** o **SpyServer** instalado en el campo o en una Raspberry Pi con conexión móvil 4G/5G, sin abrir ni un solo puerto.
* **Enlazar nodos Packet y voz digital:** conecta nodos **LinBPQ**, hotspots **Pi-Star / WPSD** o pasarelas **DVSwitch** de forma segura sin depender de DNS dinámicos.

---

## Paso 1: Descarga e instala el programa

Descarga el archivo correspondiente a tu sistema en **[Releases (última versión)](../../releases/latest)** o desde **[ea2nn.com/shacklink/](https://ea2nn.com/shacklink/)**:

* **Para Windows (recomendado — instalador clásico):**
  Descarga y ejecuta **`ShackLink-Setup-windows-amd64.exe`**. Solo tienes que seguir el asistente (*Siguiente → Siguiente → Finalizar*), elegir la carpeta que prefieras y abrir **ShackLink** desde el icono del Escritorio.
  > **Aviso de Windows SmartScreen:** al ser software independiente de radioaficionados sin certificado comercial de pago, Windows puede mostrar *"Windows protegió su PC"* la primera vez. Pulsa en **Más información** y luego en **Ejecutar de todas formas**.
  *(Si prefieres la versión portátil sin instalador, también tienes disponibles los `.exe` sueltos dentro de Releases).*
* **Para Linux de escritorio (con ventana y botones):**
  Descarga **`shacklink-gui-linux-amd64`**.
* **Para Raspberry Pi o servidores Linux sin pantalla (24/7):**
  Descarga **`shacklink-rpi-arm64`** (Raspberry Pi 3, 4 o 5), **`shacklink-rpi-armv7`** (Raspberry Pi 2/3 antigua) o **`shacklink-linux-amd64`**.

---

## Paso 2: Configuración en 3 minutos (sin consola ni PowerShell)

Al abrir **ShackLink** verás dos tarjetas grandes para elegir el papel de cada ordenador:

1. **Mi cuarto de radio (Estación):** el ordenador que se queda junto a tu emisora o receptor SDR.
2. **Conectarme desde fuera (Cliente):** el portátil o PC desde el que operas cuando estás fuera de casa.

### A) En el ordenador del cuarto de radio (Estación)
1. Abre **ShackLink** y pulsa en **Mi cuarto de radio (Estación)**.
2. **Activa tu indicativo:** escribe tu indicativo (por ejemplo, `EA2NN`) y pulsa en verificar. Recibirás un código por correo electrónico (en tu email registrado en **HamQTH**) o por radio/correo **Winlink** (`TU_INDICATIVO@winlink.org`). Al confirmarlo recibirás **1 GB gratuito** para probarlo.
3. **Arranque automático 24/7 (opcional):** activa el interruptor **Arrancar automáticamente 24/7** dentro de la propia ventana. ShackLink se configurará solo para encenderse tras un corte de luz sin que tengas que iniciar sesión ni abrir ninguna consola.
4. **Genera el código de enlace:** pulsa en **Mostrar QR / Copiar código**. Te dará un código válido durante 5 minutos para vincular tu portátil.

### B) En tu portátil de viaje (Cliente)
1. Abre **ShackLink** y pulsa en **Conectarme desde fuera (Cliente)**.
2. **Vincula tu estación:** pega el código de emparejamiento del paso anterior y ponle un nombre fácil (por ejemplo, *"Shack Casa"*). Solo tendrás que hacerlo una vez.
3. **Conecta:** elige tu estación, selecciona la actividad (**Cuarto de radio: RDP + CAT**, **Escuchar SDR: OpenWebRX+** o **Packet: LinBPQ**) y pulsa **Conectar**.

### C) Abre tus programas en 1 clic
En cuanto aparezca el indicador en verde, no hace falta memorizar direcciones ni puertos:

* **Escritorio Remoto (Windows):** pulsa el botón **Abrir Escritorio Remoto** dentro de ShackLink (o abre manualmente `127.0.0.1:13389`).
* **OpenWebRX+:** pulsa el botón **Abrir OpenWebRX+ en el navegador** (o entra en `http://127.0.0.1:18073`).
* **Control de emisora (Hamlib CAT):** pulsa **Copiar dirección CAT** y pégala en tu programa (`127.0.0.1:14532`).
* **SpyServer (SDR#):** conecta a **`127.0.0.1:15555`**.

---

## Datos gratuitos y bonos sin caducidad

* **1 GB gratuito de bienvenida** al validar tu indicativo (sin tarjeta ni compromisos).
* **Solo cuenta lo que recibes:** el contador descuenta únicamente los datos que bajan desde tu estación hacia tu portátil (imagen de pantalla o audio SDR). Mover el dial o pulsar PTT apenas consume unos kilobytes.
* **Control automático de saldo:** si tu estación se queda sin saldo, se detiene limpiamente y avisa en pantalla sin generar gastos inesperados.
* **Los bonos no caducan nunca:** recarga cuando quieras asociando el saldo directamente a tu indicativo en **[ea2nn.com/shacklink/](https://ea2nn.com/shacklink/)**:
  * **Bono QRP (50 GB):** 5 €
  * **Bono Estación Base (150 GB):** 12 €
  * **Bono Radioclub / BBS (400 GB):** 25 €

---

## Actualización desde versiones anteriores

* **Tus datos y tus GB están a salvo:** ShackLink guarda tu bóveda cifrada y tus estaciones emparejadas en una carpeta fija del sistema (`%LOCALAPPDATA%\ShackLink` en Windows y `~/.config/shacklink` en Linux). Actualizar o desinstalar el programa **nunca borra tu saldo ni tus credenciales**.
* **Si vienes de una versión portátil anterior (v1.1.x):** instala la nueva versión, abre ShackLink y pulsa en **Importar datos existentes** para traer en 1 clic tu carpeta anterior (por ejemplo `C:\ShackLink\data`).

---

## Guías avanzadas (Wiki)

Consulta nuestras guías paso a paso para configuraciones 24/7, uso con varios usuarios en Windows y modos digitales avanzados:

* **[Cómo dejar ShackLink funcionando 24/7 en Windows (interruptor 1 clic y multiusuario)](../../wiki/Windows-Servicio-24x7)**
* **[Cómo instalar ShackLink 24/7 en Raspberry Pi o Linux](../../wiki/RaspberryPi-Linux-24x7)**
* **[Lista completa de perfiles y puertos (Packet AX.25, Pi-Star, DVSwitch)](../../wiki/Perfiles-y-Puertos)**
* **[Consumo real de datos y bonos](../../wiki/Consumo-y-Bonos)**
* **[Preguntas frecuentes y solución de dudas](../../wiki/FAQ)**

---

Desarrollado por **Iván (EA2NN)** y **Casillas Radio Club (EA4RKC)** · *73!*
