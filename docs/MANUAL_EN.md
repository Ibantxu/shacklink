# Official User Manual — ShackLink v1.5.0

**ShackLink** lets you operate your amateur radio station remotely with no public IP address, no router port forwarding (NAT/UPnP), and no centralized VPN servers. All tunnels are end-to-end encrypted over the decentralized **NKN / TUNA** network.

---

## 1. Download & Checksum Verification

Download official binaries from [GitHub Releases](https://github.com/Ibantxu/shacklink/releases/latest):

| Platform | Desktop GUI | CLI / 24/7 Service |
| :--- | :--- | :--- |
| **Windows (64-bit)** | `ShackLink-Setup-windows-amd64.exe` *(recommended)* | Bundled (`shacklink-cli.exe`) |
| **Linux (x86_64)** | `shacklink-gui-linux-amd64` | `shacklink-linux-amd64` |
| **Raspberry Pi** | — | `shacklink-rpi-arm64` (64-bit) / `shacklink-rpi-armv7` (32-bit) |
| **macOS** | — | `shacklink-darwin-arm64` (Apple Silicon) / `shacklink-darwin-amd64` (Intel) |
| **Android (arm64)** | `shacklink-android-arm64.apk` *(standalone APK)* | — |

```bash
# Linux / macOS SHA-256 check
sha256sum -c SHA256SUMS.txt --ignore-missing
```

---

## 2. Standard Data Directories

Identity vaults (`vault.enc`), client ACLs (`acl.json`), and config files (`config.json`) persist across upgrades:

* **Windows:** `%LOCALAPPDATA%\ShackLink`
* **Linux / macOS (user):** `~/.config/shacklink`
* **Linux / Raspberry Pi (`systemd` root service):** `/var/lib/shacklink`
* **Android (APK):** app-private internal storage (encrypted vault backed by a random 32-byte `vault.key` with `0600` permissions)

---

## 3. Station Setup

### Option A: Desktop GUI (Windows & Linux)
1. Open **ShackLink** (`ShackLink.exe` or `./shacklink-gui-linux-amd64`).
2. In **My Radio Shack (Station)**, enter your callsign and click **Activate Station** (via HamQTH or Winlink; includes **1 GB free**).
3. Select **RX Audio input**, **TX Audio output**, and **PTT backend**, then click **Start Station** and enable **Start automatically 24/7**.

### Option B: Headless CLI (Raspberry Pi / Linux Server)
```bash
chmod +x shacklink-rpi-arm64 && sudo mv shacklink-rpi-arm64 /usr/local/bin/shacklink
sudo shacklink activate --callsign YOUR_CALLSIGN --channel hamqth --data /var/lib/shacklink
sudo shacklink station --callsign YOUR_CALLSIGN --profiles sdr,packet --data /var/lib/shacklink
```

---

## 4. Pairing a Remote Client

1. **Station:** click **Generate Pairing Code** or run `shacklink pair-code --ttl 24h`.
2. **Client:**
```bash
shacklink pair --uri "shacklink://pair?..." --alias HOME_SHACK --label Laptop
shacklink client --station HOME_SHACK --profile shack --audio-rx --audio-tx
```

---

## 5. Bidirectional Opus Audio, Web Audio, VU Meter, CAT, PTT & Android (`v1.5.0`)

* **RX / TX Audio:** Opus `32 kbps` RX (`--audio-bitrate`) and `24 kbps` TX (`--tx-bitrate`). On Linux, default mic selection automatically skips `Monitor of...` loopback sources.
* **PTT Backends (`--ptt`):** `none`, `flrig`, `hamlib`, `rts:COM2` / `rts:/dev/ttyUSB0`, `dtr:COM2` / `dtr:/dev/ttyUSB0`.
* **On-Demand Serial Open (*Lazy Open*, `v1.3.1`):** `rts:` and `dtr:` only open the serial port between `PTT ON` and `PTT OFF`, leaving COM ports unlocked while idle so **WSJT-X, WSJT-Z, or loggers** can poll CAT locally.
* **Safety Interlocks:** `500 ms` audio watchdog (`--tx-watchdog`), `180 s` TOT (`--tx-tot`), and instant release on window focus loss.
* **Live RX/TX VU Meters (`v1.4.0`):** 4 real-time GUI bars (station and client, RX and TX) via `/api/meters` showing dBFS, *peak-hold*, and `CLIP` alerts.
* **Live CAT Dial (`v1.4.0`):** Supports Hamlib `rigctld` (`4532/tcp` → `127.0.0.1:14532`) and `flrig` XML-RPC (`12345/tcp` → `127.0.0.1:22345`). Displays frequency (MHz), mode, passband (Hz), and `RX` / `PTT ON`, switchable on the fly via `/api/cat/config`.
* **Session Stability & Graceful Shutdown (`v1.4.0`):** TUNA/NCP *keepalive* and exponential backoff, `ProxyTCP` timeouts, graceful GUI exit via `SIGINT`/`SIGTERM` or the **Quit** button (closing only the browser tab leaves the local server running), and station minimum balance aligned with `TunaExit` (`0.005` NKN).
* **Standalone Android arm64 APK (`v1.5.0`):** native `ForegroundService` + `WebView` client running the static Go backend on `127.0.0.1:18081` (no NDK or Termux), featuring pure-Go DNS fallback, strict local HTTP hardening (`Host`/`Origin`, `HttpOnly; SameSite=Strict` cookie + `X-ShackLink-Token`), random `vault.key` (`0600`), and in-app OpenWebRX+ launch.
* **Browser Web Audio RX/TX (`v1.5.0`):** new **Browser (Web Audio)** device over WebSockets + Web Audio API (`/api/ws/audio/rx`, `/api/ws/audio/tx`) for mobile and PulseAudio-free environments.
* **Station Balance Standby & Auto-Recovery (`v1.5.0`):** when station balance drops below minimum, the process enters standby and resumes automatically once topped up.

---

## 6. Practical Examples & Loopback Ports

```powershell
# Windows USB/microHAM on COM2
& "C:\Program Files\ShackLink\shacklink-cli.exe" station --callsign YOUR_CALLSIGN --audio-in "High Definition" --audio-out "Speakers (2- High Definition" --ptt "rts:COM2"
```

| Profile | Station Service | Client Loopback (`127.0.0.1`) |
| :--- | :--- | :--- |
| **`shack`** | RDP (`3389/tcp`) / VNC (`5900/tcp`) | `:13389` / `:15900` |
| **`shack`** | Hamlib (`4532/tcp`) / `flrig` XML-RPC (`12345/tcp`) / `flrig`-DXSpider (`7300/tcp`) | `:14532` / `:22345` / `:17300` |
| **`sdr`** | OpenWebRX+ (`8073/tcp`) / SpyServer (`5555/tcp`) | `:18073` / `:15555` |
| **`packet`** | LinBPQ AXUDP (`10093/udp`) | `:10094` |
| **`pistar`** | Pi-Star/WPSD HTTP (`80/tcp`) / HTTPS (`443/tcp`) | `:18080` / `:18443` |
| **`dvswitch`** | HTTP (`80`/`8080`), AMI (`5038/tcp`), USRP (`50001–50002/udp`) | `:18080`/`18081`, `:15038`, `:50001`–`:50002` |
