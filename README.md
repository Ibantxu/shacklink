# ShackLink

**ShackLink no es otro escritorio remoto.** Es un puente de red punto a punto cifrado (TCP, UDP y audio Opus nativo) sobre **NKN + TUNA**, diseñado específicamente para radioaficionados y experimentadores.

Conecta equipos, SDRs, nodos, repetidores o tu cuarto de radio completo **detrás de CG-NAT, 4G/5G, Starlink o redes de radioclub/ayuntamiento** sin abrir un solo puerto en el router, sin IP pública, sin DynDNS y sin mantener un servidor VPN.

Un único binario en Go puro (`CGO_ENABLED=0`) para **Windows, Linux, Raspberry Pi, macOS y Android (arm64)**.

---

## ¿Qué puedes montar con ShackLink en 5 minutos?

### 1. SDR privado de radioclub detrás de cualquier router (modo `strict`)
Instala **OpenWebRX+** o **SpyServer** en una Raspberry Pi o MiniPC en la sede del club (aunque la red esté detrás de CG-NAT o de un firewall municipal). Con `"strict": true` en `config.json`, los socios acceden a `http://127.0.0.1:18073` en su navegador y **la estación bloquea cualquier otro puerto** (ni SSH, ni el resto de la LAN quedan expuestos).

### 2. Repetidor, hotspot o estación en el monte por 4G / Starlink
Administra **Pi-Star / WPSD**, **DVSwitch**, **AllStarLink**, cuadros de telemetría solar/baterías o paneles **Node-RED** en ubicaciones remotas sin pagar IP fija ni montar túneles reversos frágiles contra un VPS.

### 3. Enlaces Packet, nodos y clústeres sin DynDNS
Monta puentes UDP y TCP persistentes para **LinBPQ (AXUDP)**, nodos **DXSpider** o servidores **CW Skimmer** autenticados por clave pública. Emparejas una vez mediante código o QR de un solo uso y el enlace sobrevive a cambios de IP y reinicios.

### 4. Estación remota completa sin atarte a un solo software
* **CAT en vivo (`rigctld` / Hamlib y `flrig`)**: mapeado a `127.0.0.1` local (`14532` y `22345`) y con **dial VFO en tiempo real** en la GUI (frecuencia, modo, ancho de banda y PTT/RX), activable o modificable en caliente.
* **Audio RX y TX nativo en Opus** (48 kHz mono, 20 ms, baja latencia) con **vúmetro RX/TX en vivo** (4 barras en la GUI con lectura en dBFS, *peak-hold* e indicador `CLIP`), modo **Navegador (Web Audio)** para móvil/sin PulseAudio, silencio al vuelo y vinculación automática a tu sesión.
* **Control PTT seguro** compatible con `flrig` (XML-RPC), `hamlib` (`rigctld`), puerto serie físico (`RTS` / `DTR` para interfaces como microHAM o USB-serie) o solo audio/VOX. Incluye **exclusividad de operador**, **Watchdog automático de 500 ms** (suelta PTT al instante si se pierde el audio o la red) y **TOT máximo de 180 s**.
* **Escritorio remoto opcional (RDP / VNC)** sobre el mismo túnel si necesitas ver WSJT-X/Z, JTDX o tu software habitual en el PC del shack.

### 5. Modo taller (`--profile custom` + `--allow-ports`)
¿Tienes un controlador de rotor, un conmutador de antenas web, un amplificador con interfaz LAN, Wavelog/Cloudlog o Grafana en el cuarto de radio? Autoriza ese puerto TCP o UDP en la estación y tráelo a tu `127.0.0.1` como si estuvieras enchufado al mismo switch.

---

## Perfiles incluidos de serie

| Perfil (`--profile`) | Uso típico | Puertos tunelizados (Remoto → Local) |
| :--- | :--- | :--- |
| **`shack`** | Cuarto de radio completo | RDP `3389→13389`, VNC `5900→15900`, Hamlib CAT `4532→14532`, `flrig` XML-RPC `12345→22345`, `flrig`/DXSpider `7300→17300` + Audio RX/TX Opus, vúmetro y PTT |
| **`sdr`** | Receptor SDR compartido | OpenWebRX+ `8073→18073`, SpyServer `5555→15555` |
| **`packet`** | Nodos Packet / BBS | LinBPQ AXUDP `UDP 10093→10094` |
| **`pistar`** | Hotspots DMR/D-STAR/YSF | Pi-Star / WPSD HTTP `80→18080`, HTTPS `443→18443` |
| **`dvswitch`** | Pasarelas digitales | Dashboard `80→18080`, `8080→18081`, AMI `5038→15038`, USRP `UDP 50001–50002` |
| **`custom`** | Cualquier proyecto TCP/UDP | Definido al vuelo con `--proto tcp|udp --remote-port X --local-port Y` |

---

## Ejemplos rápidos en consola (Linux / Raspberry Pi / Windows)

```bash
# 1) Estación de radioclub blindada SOLO para OpenWebRX+ (modo strict en config.json)
printf '{
  "strict": true,
  "profiles": ["openwebrx"]
}
' > /var/lib/shacklink/config.json
shacklink station --callsign EA4RKC --data /var/lib/shacklink

# 2) Estación HF con Audio RX/TX Opus y PTT por flrig (o rts:COM5 / hamlib:127.0.0.1:4532)
shacklink audio-devices
shacklink station --callsign EA2NN --audio-in "USB Audio" --audio-out "USB Audio" --ptt flrig:127.0.0.1:12345

# 3) Generar código/QR de emparejamiento de un solo uso (válido 24 h)
shacklink pair-code --data /var/lib/shacklink

# 4) Conectar desde cualquier portátil a un SDR de club o a tu cuarto de radio con audio RX/TX
shacklink client --station EA4RKC --profile sdr
shacklink client --station EA2NN --profile shack --audio-rx --audio-tx

# 5) Exponer un equipo o panel web propio (ej. conmutador de antenas en TCP 8088)
shacklink station --callsign EA2NN --allow-ports tcp:8088
shacklink client --station EA2NN --profile custom --proto tcp --remote-port 8088 --local-port 18088
```

---

## Arquitectura y seguridad

* **Sin puertos abiertos ni IP pública:** Funciona tras CG-NAT, 4G/5G, Starlink o redes corporativas sin tocar el cortafuegos.
* **Cifrado extremo a extremo (E2E) y red descentralizada:** El tráfico viaja cifrado de punta a punta con claves propias almacenadas en bóveda local (`vault.enc`); ningún servidor central puede inspeccionar tus sesiones ni convertirse en punto único de fallo.
* **Control de acceso estricto:** Lista ACL local por clave pública, lista blanca de puertos por perfil, modo `strict` para estaciones compartidas, protección anti-flood y tope de ancho de banda de 3,5 Mbps.
* **Multi-estación y servicio 24/7:** Gestiona varias estaciones desde un mismo cliente (por ejemplo, tu estación personal y el SDR del radioclub) y activa el arranque automático en segundo plano en Windows y Linux.
* **Diagnóstico sin fugas:** Logs locales con rotación automática y ocultación de credenciales/tokens (`[REDACTED]`).

---

## 1. Descarga

Descarga el instalador o binario de tu sistema desde la pestaña **Lanzamientos (Releases)** de este repositorio:
* **Windows (Estación y Cliente con interfaz gráfica):** instalador `ShackLink-Setup-windows-amd64.exe` o binarios portables `shacklink-gui-windows-amd64.exe` y `shacklink-windows-amd64.exe`
* **Linux (PC y escritorio):** `shacklink-gui-linux-amd64` y `shacklink-linux-amd64`
* **Raspberry Pi / servidores ARM:** `shacklink-rpi-arm64` (64 bits) o `shacklink-rpi-armv7` (32 bits)
* **Android (móvil/tablet arm64):** `shacklink-android-arm64.apk` (app independiente con servicio en segundo plano, WebView, OpenWebRX+ y audio RX/TX web)

## 2. Puesta en marcha de la Estación (PC o Raspberry Pi del shack)

1. Abre **ShackLink GUI** (o lanza `shacklink station` en consola) en el equipo conectado a tu radio, SDR o nodo.
2. Introduce tu **indicativo** (ej. `EA2NN`), selecciona opcionalmente tus tarjetas de audio RX/TX y modo PTT, y pulsa **Iniciar Estación** (o activa el arranque **24/7**).
3. Solicita tu **bono de bienvenida gratuito de 1 GB** (verificación de indicativo).
4. Copia el código **URI de emparejamiento** (`shacklink://pair?...`) o escanea el **código QR** generado.

## 3. Conexión desde el Cliente (portátil, oficina o segunda vivienda)

1. Abre **ShackLink GUI** en el equipo remoto y pega la URI `shacklink://pair?...` en **Emparejar**.
2. Elige la estación (puedes tener varias guardadas), selecciona el perfil (`shack`, `sdr`, `packet`, etc.) y pulsa **Conectar**.
3. El túnel quedará operativo sobre transporte `tuna` unificado sin necesidad de volver a emparejar tras reinicios o recargas.

## 4. Bonos de tráfico y horas estimadas de operación

Sin cuotas mensuales fijas ni caducidad forzada. Cuando agotes el bono inicial de **1 GB**, puedes recargar tráfico adicional directamente desde la aplicación:

| Bono | Tráfico | Precio | Solo CAT / CW (~18 MB/h) | FT8 + Escritorio Remoto (~100 MB/h) | Fonía SSB + Audio (~180 MB/h) | SDR con Cascada (~400 MB/h) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Bienvenida (Gratis)** | **1 GB** | **0 €** | ~55 h | ~10 h | ~5,5 h | ~2,5 h |
| **Bono QRP** | **50 GB** | **5 €** | ~2.750 h | ~500 h | ~280 h | ~125 h |
| **Bono Estación Base** | **150 GB** | **12 €** | ~8.300 h | ~1.500 h | ~850 h | ~375 h |
| **Bono Radioclub / BBS** | **400 GB** | **25 €** | ~22.000 h | ~4.000 h | ~2.250 h | ~1.000 h |

> *Nota: El consumo real depende de la tasa de refresco de pantalla, la calidad de audio configurada y si hay varios usuarios conectados simultáneamente en modo radioclub.*

---

## Documentación y Manuales / Documentation

* **[Manual de Uso Completo v1.5.0 (Español)](docs/MANUAL.md)** — Instalación, cliente Android arm64, audio web RX/TX, vúmetro, CAT `rigctld`/`flrig`, PTT *lazy open* y ejemplos prácticos.
* **[Complete User Manual v1.5.0 (English)](docs/MANUAL_EN.md)** — Setup guide, Android arm64 APK, Web Audio RX/TX, live VU meters, `rigctld`/`flrig` CAT dial, lazy-open serial PTT, and practical examples.
* **[Wiki Oficial / Official Wiki](https://github.com/Ibantxu/shacklink/wiki)** — Guías rápidas por plataforma, perfiles y arquitectura técnica.
