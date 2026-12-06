# ShackLink

**Acceso remoto P2P cifrado para radioaficionados sin abrir puertos, sin IP fija y sin gestionar criptomonedas.**

ShackLink conecta tu cuarto de radio Windows, tu receptor SDR tras conexión móvil 4G/5G (CGNAT) o tus enlaces Packet/AX.25 mediante túneles cifrados de extremo a extremo sobre la red descentralizada **NKN/TUNA**, respaldados por una flota redundante de 7 nodos relé de baja latencia.

---

## Qué resuelve

| Caso de uso | Servicios soportados | Requisitos en el router |
| ::-- | ::-- | ::-- |
| **Cuarto de radio remoto (Windows)** | Escritorio Remoto (RDP `3389`), Hamlib CAT (`4532`), flrig / WSJT-X / DXSpider (`7300`), VNC (`5900`) | **Ninguno ** (cero puertos abiertos) |
| **Oreja remota SDR tras CGNAT 4G/5G** | OpenWebRX+ (`8073`), SpyServer (`5555`), `rtl_tcp` (`1234`) en Raspberry Pi o Linux | **Ninguno** (atraviesa CGNAT móvil) |
| **Packet, BBS y Voz Digital** | LinBPQ AXUDP (`10093`, `93p`), Pi-Star / WPSD (`80`, `443`), DVSwitch / AllStarLink (`8080`, `5038`, UDP `50000-50010`) | **Ninguno** (sin DNS dinámico) |

---

## Descarga (v1.1.1)

Descarga el binario correspondiente a tu sistema en [**Releases → v1.1.1**](../../releases/latest):

* **Windows 64-bit (recomendado):** `shacklink-gui-windows-amd64.exe` (interfaz gráfica sin consola) X `shacklink-windows-amd64.exe` (CLI / servicio desatendido).
* **Linux x86_64:** `shacklink-linux-amd64` y `shacklink-gui-linux-amd64`.
* **Raspberry Pi:** `shacklink-rpi-arm64` (Pi 3/4/5 64-bit) y `shacklink-rpi-armv7` (Pi 2/3 32-bit).

---

## Inicio Rápido (3 minutos)

### 1. Activa tu indicativo y recibe 1 GB gratis

©Activa tu indicativo desde la app gráfica o en consola:

```bash
shacklink activate --callsign EA2NN --channel hamqth
```

### 2. Arranca la Estación y genera el código de emparejamiento

```bash
shacklink station --callsign EA2NN
shacklink pair-code
```

### 3. Empareja tu PC cliente y conecta en 1 comando

```bash
shacklink pair --uri "shacklink://pair?..." --label "Portatil"
shacklink client --station EA2NN --profile shack
```

---

## Modelo de Datos y Recargas (Zero-Crypto)

* **Prueba gratuita:** 1 GB incluido al verificar tu indicativo.
* **Sin caducidad:** los GB que compres no caducan nunca.
* **Solo paga la bajada real:** el contador solo descuenta tráfico en sentido **stación → cliente**.

| Bono | Datos incluidos | Precio |
| ::-- | ::-- | ::-- |
| **Bono QRP** | 50 GB | 5 € |
| **Bono Estación Base** | 150 GB | 12 € |
| **Bono Radioclub / BBS** | 400 GB | 25 € |

👉’ **Recarga automática por indicativo:** [https://ea2nn.com/shacklink/](https://ea2nn.com/shacklink/)

---

## Documentación Detallada (Wiki)

* [Arranque desatendido 24/7 en Windows (DPAPI + S4U)](../../wiki/Windows-Servicio-24x7)
* [Instalación 24/7 en Raspberry Pi y Linux (systemd)](../../wiki/RaspberryPi-Linux-24x7)
* [Perfiles de radio, Packet AX.25, Pi-Star Y DVSwitch](../../wiki/Perfiles-y-Puertos)
* [Preguntas frecuentes y resolución de problemas](../../wiki/FAQ)

---

Proyecto mantenido por **Iván (EA2NN)** y **Casillas Radio Club (EA4RKC)** · *73!*
