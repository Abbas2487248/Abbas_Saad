#!/usr/bin/env bash
set -euo pipefail

mkdir -p /root/.config/tigervnc
touch /root/.Xresources /root/.Xauthority

cat > /root/.config/tigervnc/xstartup <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
xrdb /root/.Xresources
exec dbus-launch --exit-with-session startxfce4
EOF
chmod +x /root/.config/tigervnc/xstartup

tigervncserver :1 \
  -geometry "${VNC_GEOMETRY:-1280x720}" \
  -depth 24 \
  -xstartup /root/.config/tigervnc/xstartup \
  -rfbport 5901 \
  -localhost yes \
  -SecurityTypes None

exec websockify --heartbeat=30 --web=/opt/noVNC/ 6080 127.0.0.1:5901
