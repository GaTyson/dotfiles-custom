#!/usr/bin/env bash
# Copia in questa cartella le versioni attuali dei file personalizzati
set -euo pipefail
D="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$D"/{libinput-gestures,picom,lightdm,scripts}

cp ~/.config/libinput-gestures.conf "$D/libinput-gestures/"
cp ~/.config/bspwm/config/picom/picom-animations.conf "$D/picom/"
cp /usr/local/bin/lightdm-rice "$D/lightdm/"
cp ~/.config/bspwm/config/modules/09-lightdm.sh "$D/lightdm/"

: > "$D/scripts/percorsi.txt"
for s in world-clock show-cal; do
    p=$(command -v "$s" || find "$HOME" -path "$D" -prune -o -type f -name "$s" -print 2>/dev/null | head -n 1) || true
    if [[ -z $p ]]; then
        echo "ATTENZIONE: $s non trovato"
        continue
    fi
    cp "$p" "$D/scripts/$s"
    echo "$s ${p#"$HOME"/}" >> "$D/scripts/percorsi.txt"
done

# Dove vengono richiamati i due script (barra, scorciatoie)

echo "Backup aggiornato in $D"
