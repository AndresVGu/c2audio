#!/bin/bash

# esperar a que ALSA cargue
sleep 5

# comprobar si alsamixer / amixer existen
if command -v amixer >/dev/null 2>&1; then

    # seleccionar tarjeta Intel PCH
    CARD=$(aplay -l | grep -i "HDA Intel PCH" | awk -F'[: ]+' '{print $3}' | head -n1)

    if [ ! -z "$CARD" ]; then
        # poner volumen al 100%
        amixer -c "$CARD" sset Master 100% unmute

        # setear salida default
        echo "defaults.pcm.card $CARD" > /etc/asound.conf
        echo "defaults.ctl.card $CARD" >> /etc/asound.conf
    fi
fi

exit 0