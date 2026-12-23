# Manual de Uso Oficial — ShackLink v1.5.0

**ShackLink** permite operar tu cuarto de radio de forma remota sin IP pública, sin abrir puertos en el router (NAT/UPnP) y sin servidores VPN centrales. Todo el tráfico viaja cifrado de extremo a extremo sobre la red descentralizada **NKN / TUNA** mediante túneles multipath de baja latencia.

---

## 1. Descarga y verificación de integridad

Descarga los binarios oficiales desde [Releases de GitHub](https://github.com/Ibantxu/shacklink/releases/latest):

| Plataforma | GUI (Ventana) | Consola (CLI / Servicio 24/7) |
| :--- | :--- | :--- |
| **Windows (64 bits)** | `ShackLink-Setup-windows-amd64.exe` *(recomendado)* | Incluido en el instalador (`shacklink-cli.exe`) |
| **Linux (x86_64)** | `shacklink-gui-linux-amd64` | `shacklink-linux-amd64` |
| **Raspberry Pi** | — | `shacklink-rpi-arm64` (64 bits) / `shacklink-rpi-armv7` (32 bits) |
| **macOS** | — | `shacklink-darwin-arm64` (Apple Silicon) / `shacklink-darwin-amd64` (Intel) |
| **Android (arm64)** | `shacklink-android-arm64.apk` *(app independiente)* | — |

```bash
# Verificar huella SHA-256 en Linux / macOS
sha256sum -c SHA256SUMS.txt --ignore-missing
```

```powershell
# Verificar huella SHA-256 en Windows (PowerShell)
Get-FileHash .\ShackLink-Setup-windows-amd64.exe -Algorithm SHA256
```

---

## 2. Carpetas de datos del sistema

ShackLink guarda tu bóveda cifrada (`vault.enc`), lista de clientes autorizados (`acl.json`) y configuración (`config.json`) en rutas estándar que **no se borran al actualizar o desinstalar**:

* **Windows:** `%LOCALAPPDATA%\ShackLink`
* **Linux / macOS (usuario normal):** `~/.config/shacklink`
* **Linux / Raspberry Pi (servicio `systemd` como `root`):** `/var/lib/shacklink`
* **Android (APK):** almacenamiento privado interno de la aplicación (bóveda cifrada con clave aleatoria `vault.key` `0600`)

---

## 3. Puesta en marcha de la Estación (PC del cuarto de radio)

### Opción A: Con interfaz gráfica (Windows y Linux de escritorio)
1. Abre **ShackLink** (`ShackLink.exe` en Windows o `./shacklink-gui-linux-amd64` en Linux).
2. En **Mi cuarto de radio (Estación)**, introduce tu indicativo y pulsa **Activar estación** (verificación por HamQTH o Winlink; incluye **1 GB gratuito** de bienvenida).
3. Configura **Audio RX** (entrada desde la emisora) y, para transmitir voz remota, **salida Audio TX** y **control PTT**.
4. Pulsa **Iniciar estación** y activa **Arrancar automáticamente 24/7** (`S4U` en Windows / `systemd` en Linux).

### Opción B: Por consola (Raspberry Pi / Linux sin pantalla)
```bash
chmod +x shacklink-rpi-arm64 && sudo mv shacklink-rpi-arm64 /usr/local/bin/shacklink
sudo shacklink activate --callsign TU_INDICATIVO --channel hamqth --data /var/lib/shacklink
sudo shacklink station --callsign TU_INDICATIVO --profiles sdr,packet --data /var/lib/shacklink
```

---

## 4. Vincular un Cliente remoto

1. **En la Estación:** pulsa **Generar código de emparejamiento** o ejecuta `shacklink pair-code --ttl 24h`.
2. **En el Cliente:** pega el enlace `shacklink://pair?...` en la GUI o ejecuta:
```bash
shacklink pair --uri "shacklink://pair?..." --alias MI_SHACK --label Portatil
shacklink client --station MI_SHACK --profile shack --audio-rx --audio-tx
```

---

## 5. Audio RX/TX en Opus, Web Audio, vúmetro, CAT, PTT y Android (`v1.5.0`)

* **Audio RX (Estación → Cliente):** Opus `32 kbps` (`--audio-bitrate 16..64`), vinculable a VNC/RDP o continuo (`--audio-always`).
* **Audio TX (Cliente → Estación):** Opus `24 kbps` (`--tx-bitrate`). En Linux, si dejas el micrófono como predeterminado del sistema, ShackLink omite automáticamente `Monitor of...` para evitar acoples.
* **Backends PTT (`--ptt`):** `none`, `flrig` (`127.0.0.1:12345`), `hamlib` (`127.0.0.1:4532`), `rts:COM2` / `rts:/dev/ttyUSB0` y `dtr:COM2` / `dtr:/dev/ttyUSB0`.
* **Apertura bajo demanda (*Lazy Open*, `v1.3.1`):** `rts:` y `dtr:` solo abren el puerto COM/TTY entre `PTT ON` y `PTT OFF`, dejándolo libre en reposo para **WSJT-X, WSJT-Z, JTDX o loggers**.
* **Seguridad TX:** Watchdog automático (`--tx-watchdog 500` ms), TOT (`--tx-tot 180` s) y corte inmediato al perder foco (`Alt+Tab`).
* **Vúmetro RX/TX en vivo (`v1.4.0`):** 4 barras en la GUI (estación y cliente, RX y TX) vía `/api/meters` con nivel en dBFS, marca de *peak-hold* y aviso `CLIP`.
* **Lectura CAT en tiempo real (`v1.4.0`):** soporte para Hamlib `rigctld` (`4532/tcp` → `127.0.0.1:14532`) y `flrig` XML-RPC (`12345/tcp` → `127.0.0.1:22345`). Muestra frecuencia en MHz, modo, ancho de banda y estado `RX` / `PTT ON`, activable en caliente mediante `/api/cat/config`.
* **Estabilidad y cierre ordenado (`v1.4.0`):** *keepalive*, *backoff* exponencial en túneles TUNA (`ncp-go`), timeouts en `ProxyTCP`, apagado limpio en la GUI (`SIGINT`/`SIGTERM` y botón **Salir** —cerrar solo la pestaña del navegador no detiene el servidor local—) y saldo mínimo de estación alineado con `TunaExit` (`0.005` NKN).
* **Cliente Android arm64 independiente (`v1.5.0`):** APK nativo (`ForegroundService` + `WebView` sobre `127.0.0.1:18081`, sin NDK ni Termux) con respaldo DNS para entornos sin `/etc/resolv.conf`, blindaje HTTP local (`Host`/`Origin`, cookie `HttpOnly; SameSite=Strict` y cabecera `X-ShackLink-Token`), clave de bóveda aleatoria `vault.key` (`0600`) y apertura directa de OpenWebRX+ desde la propia app.
* **Audio RX/TX Web (`v1.5.0`):** nueva opción **Navegador (Web Audio)** por WebSocket + Web Audio API (`/api/ws/audio/rx` y `/api/ws/audio/tx`) para escuchar y transmitir desde Android o sistemas sin PulseAudio.
* **Espera de saldo y autorecuperación en estación (`v1.5.0`):** si la estación se queda por debajo del saldo mínimo, entra en modo espera sin cerrar el proceso y retoma el túnel automáticamente al recibir recarga.

---

## 6. Ejemplos prácticos

```powershell
# Windows: microHAM / USB en COM2 + Audio bidireccional
& "C:\Program Files\ShackLink\shacklink-cli.exe" audio-devices
& "C:\Program Files\ShackLink\shacklink-cli.exe" station --callsign TU_INDICATIVO --audio-in "High Definition" --audio-out "Altavoces (2- High Definition" --ptt "rts:COM2"
```

```bash
# Linux con flrig compartido (CAT + PTT sin conflictos)
shacklink station --callsign TU_INDICATIVO --audio-in "USB Audio" --audio-out "USB Audio" --ptt flrig

# Raspberry Pi: OpenWebRX+ (http://127.0.0.1:18073) y Packet AXUDP (127.0.0.1:10093)
sudo shacklink station --callsign TU_INDICATIVO --profiles sdr,packet --data /var/lib/shacklink
```

---

## 7. Perfiles y puertos locales (`127.0.0.1`)

| Perfil | Servicio en Estación | Dirección local en Cliente |
| :--- | :--- | :--- |
| **`shack`** | RDP (`3389/tcp`) / VNC (`5900/tcp`) | `127.0.0.1:13389` / `127.0.0.1:15900` |
| **`shack`** | Hamlib (`4532/tcp`) / `flrig` XML-RPC (`12345/tcp`) / `flrig`-DXSpider (`7300/tcp`) | `127.0.0.1:14532` / `127.0.0.1:22345` / `127.0.0.1:17300` |
| **`sdr`** | OpenWebRX+ (`8073/tcp`) / SpyServer (`5555/tcp`) | `127.0.0.1:18073` / `127.0.0.1:15555` |
| **`packet`** | LinBPQ AXUDP (`10093/udp`) | `127.0.0.1:10094` |
| **`pistar`** | Pi-Star/WPSD HTTP (`80/tcp`) / HTTPS (`443/tcp`) | `127.0.0.1:18080` / `127.0.0.1:18443` |
| **`dvswitch`** | HTTP (`80`/`8080`), AMI (`5038/tcp`), USRP (`50001–50002/udp`) | `127.0.0.1:18080`/`18081`, `:15038`, `:50001`–`:50002` |
| **`custom`** | Puerto personalizado | `--local-port`, `--remote-port`, `--proto` |
