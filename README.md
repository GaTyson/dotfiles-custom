# dotfiles-custom

Personalizzazioni personali per la rice di [gh0stzk](https://github.com/gh0stzk/dotfiles) (Arch Linux + bspwm + X11), pensate per un portatile HP Stream con touchpad ELAN0715.

Tengo queste modifiche in un repo separato, così un aggiornamento della rice non le cancella e posso rimetterle su una nuova installazione in pochi minuti.

## Contenuto

| File | Destinazione | A cosa serve |
|------|--------------|--------------|
| `libinput-gestures/libinput-gestures.conf` | `~/.config/libinput-gestures.conf` | Swipe a tre dita per cambiare desktop virtuale |
| `picom/picom-animations.conf` | `~/.config/bspwm/config/picom/picom-animations.conf` | Animazioni picom (versione personalizzata) |
| `bspwm/bspwmrc-additions.txt` | `~/.config/bspwm/bspwmrc` | Riga di autostart di `libinput-gestures` da aggiungere a mano |
| `install.sh` | (da eseguire) | Installa i pacchetti e copia tutto al posto giusto |

## Gesture

Configurazione in `libinput-gestures.conf`:

```
gesture swipe left  3 bspc desktop -f next.local
gesture swipe right 3 bspc desktop -f prev.local
```

- Il cambio desktop è ciclico: dal 6 con `next` si torna all'1, dall'1 con `prev` si va al 6 (lo fa `bspc` di suo).
- Se la direzione sembra invertita, basta scambiare `next` e `prev`.
- Le gesture scattano a gesto concluso: non esiste un movimento "uno a uno" come in Hyprland, perché bspwm su X11 non lo permette.

## Ripristino su una nuova installazione

Prerequisiti: rice di gh0stzk già installata e `yay` disponibile.

```bash
git clone git@github.com:GaTyson/dotfiles-custom.git ~/dotfiles-custom
cd ~/dotfiles-custom
./install.sh
```

Lo script:

1. installa `libinput-gestures` e `xdotool`
2. aggiunge l'utente al gruppo `input`
3. copia il file delle gesture in `~/.config/`
4. salva una copia `.bak` di `picom-animations.conf` e ci mette la versione personalizzata
5. aggiunge l'autostart nel `bspwmrc`, solo se non è già presente

Alla fine **fai logout e login**, altrimenti il gruppo `input` non viene applicato e le gesture non funzionano. Poi ricarica bspwm con `bspc wm -r`.

### Verifica

```bash
groups                           # deve comparire "input"
pgrep -af libinput-gestures      # deve uscire una riga sola
```

Se qualcosa non va, per vedere cosa rileva il touchpad (in questa modalità i comandi non vengono eseguiti):

```bash
libinput-gestures-setup stop
libinput-gestures -d
```

## Autostart

La riga che parte dal `bspwmrc` è:

```sh
pgrep -f libinput-gestures >/dev/null || libinput-gestures &
```

Non usare anche `libinput-gestures-setup autostart`, altrimenti parte due volte. Se l'hai fatto per sbaglio: `libinput-gestures-setup noautostart`.

## Animazioni picom

La rice include già `picom-animations.conf` con le animazioni di apertura, chiusura e ridimensionamento. Il file in questo repo è la mia versione. Se ho aggiunto i trigger `show` e `hide` per l'effetto di scorrimento al cambio desktop, sono in quel file:

- la direzione dello scorrimento è fissa (picom non sa in che verso ho fatto lo swipe)
- i trigger scattano anche per altre finestre che vengono nascoste o mostrate, non solo al cambio desktop
- dopo ogni modifica riavvia picom: `pkill picom; picom --config ~/.config/bspwm/config/picom/picom.conf`

## Dopo un aggiornamento della rice

Un aggiornamento dei dotfiles di gh0stzk può sovrascrivere `bspwmrc` e `picom-animations.conf`. Prima di aggiornare:

```bash
cp -r ~/.config/bspwm ~/bspwm-backup-$(date +%F)
```

Dopo l'aggiornamento:

1. controlla se la riga di autostart è ancora nel `bspwmrc`: `grep -n libinput-gestures ~/.config/bspwm/bspwmrc`
2. confronta il file animazioni della rice con il mio: `diff ~/dotfiles-custom/picom/picom-animations.conf ~/.config/bspwm/config/picom/picom-animations.conf`
3. se la rice ha novità nel file, uniscile a mano invece di rilanciare `install.sh`, che sovrascriverebbe con la copia vecchia

## Aggiornare il repo

Dopo aver cambiato qualcosa:

```bash
cd ~/dotfiles-custom
cp ~/.config/libinput-gestures.conf libinput-gestures/
cp ~/.config/bspwm/config/picom/picom-animations.conf picom/
git add .
git commit -m "Descrizione della modifica"
git push
```

## Problemi noti

- **Le gesture non fanno nulla:** controlla di essere nel gruppo `input` (serve logout/login) e che giri una sola istanza.
- **Il desktop cambia di più di uno scatto:** verifica che non ci siano due istanze (`pgrep -af libinput-gestures`).
- **Il comando funziona a mano ma non con lo swipe:** crea uno script che esporti `DISPLAY=:0` e richiamalo dal file di configurazione con il percorso assoluto.


Scorciatoie: `Super + c` calendario, `Super + h` orologio mondiale (in `sxhkdrc`, ripristinate da `install.sh`).
