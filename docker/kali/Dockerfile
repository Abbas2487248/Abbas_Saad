FROM kalilinux/kali-rolling

LABEL org.opencontainers.image.source="https://github.com/Abbas2487248/Abbas_Saad"

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
      kali-linux-core \
      xfce4 xfce4-terminal \
      tigervnc-standalone-server websockify \
      dbus-x11 x11-xserver-utils \
      firefox-esr \
      python3 python3-pip python3-venv \
      php-cli php-curl php-mysql php-mbstring php-xml \
      git curl wget nano vim unzip zip \
      nmap sqlmap net-tools procps ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY vendor/noVNC/ /opt/noVNC/
COPY docker/start-desktop.sh /usr/local/bin/start-desktop.sh

RUN chmod +x /usr/local/bin/start-desktop.sh \
    && test -f /opt/noVNC/vnc.html \
    && test -f /opt/noVNC/LICENSE.txt

EXPOSE 6080

CMD ["/usr/local/bin/start-desktop.sh"]
