#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${SHACKLINK_RELEASE_URL:-https://ea2nn.com/downloads/shacklink}"
BIN_PATH="/usr/local/bin/shacklink"
DATA_DIR="/var/lib/shacklink"

ARCH="$(uname -m)"
case "$ARCH" in
  aarch64|arm64) BIN_NAME="shacklink-rpi-arm64" ;;
  armv7l)        BIN_NAME="shacklink-rpi-armv7" ;;
  x86_64)        BIN_NAME="shacklink-linux-amd64" ;;
  *) echo "Arquitectura no soportada: $ARCH"; exit 1 ;;
esac

echo "=== Instalador ShackLink para Raspberry Pi / Linux ($ARCH) ==="
read -rp "Introduce tu indicativo (ej. EA2NN): " CALLSIGN
CALLSIGN="$(echo "$CALLSIGN" | tr '[:lower:]' '[:upper:]' | xargs)"
[ -n "$CALLSIGN" ] || { echo "Indicativo obligatorio."; exit 1; }

echo "[1/4] Descargando $BIN_NAME..."
sudo curl -fsSL "${BASE_URL}/${BIN_NAME}" -o "${BIN_PATH}.new"
sudo chmod +x "${BIN_PATH}.new"
sudo mv "${BIN_PATH}.new" "${BIN_PATH}"
sudo mkdir -p "${DATA_DIR}"

echo "[2/4] Activación de estación (7 GB de bienvenida)..."
read -rp "¿Activar ahora con https://api.ea2nn.com? [s/N]: " DO_ACT
if [[ "${DO_ACT,,}" == "s" ]]; then
  read -rp "Canal [hamqth / winlink / manual]: " CHAN
  sudo "${BIN_PATH}" activate --callsign "${CALLSIGN}" --channel "${CHAN:-hamqth}" --data "${DATA_DIR}" || true
fi

echo "[3/4] Creando servicio systemd (shacklink-station.service)..."
sudo tee /etc/systemd/system/shacklink-station.service >/dev/null << 'SERVICE_EOF'
[Unit]
Description=ShackLink Estacion P2P
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=/usr/local/bin/shacklink station --callsign __CALLSIGN__ --transport base --data /var/lib/shacklink
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
SERVICE_EOF
sudo sed -i "s/__CALLSIGN__/${CALLSIGN}/g" /etc/systemd/system/shacklink-station.service

sudo systemctl daemon-reload
sudo systemctl enable --now shacklink-station.service

echo "[4/4] Esperando registro NKN (8s) y generando QR de emparejamiento..."
sleep 8
sudo "${BIN_PATH}" pair-code --data "${DATA_DIR}" || true
echo "Listo. Consulta logs con: journalctl -u shacklink-station -f"
