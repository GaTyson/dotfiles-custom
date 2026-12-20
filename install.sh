#!/bin/sh
set -e
D="$(cd "$(dirname "$0")" && pwd)"

# Pacchetti e permessi
yay -S --needed libinput-gestures xdotool
sudo gpasswd -a "$USER" input

# Gesture
cp "$D/libinput-gestures/libinput-gestures.conf" ~/.config/

# Animazioni picom (fai prima un backup dell'originale)
cp ~/.config/bspwm/config/picom/picom-animations.conf{,.bak}
cp "$D/picom/picom-animations.conf" ~/.config/bspwm/config/picom/

# Autostart nel bspwmrc, solo se non c'è già
grep -q "libinput-gestures" ~/.config/bspwm/bspwmrc || \
  printf '\n# Launch touchpad gestures\npgrep -f libinput-gestures >/dev/null || libinput-gestures &\n' >> ~/.config/bspwm/bspwmrc

echo "Fatto. Fai logout/login (gruppo input) e poi: bspc wm -r"
