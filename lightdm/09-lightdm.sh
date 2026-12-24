ldm_rice=$(cat "$HOME/.config/bspwm/.rice")
ldm_dir="$HOME/.config/bspwm/rices/$ldm_rice"

ldm_wall=${DEFAULT_WALL-}
[[ -f $ldm_wall ]] || ldm_wall=$(find -L "$ldm_dir/walls" -type f | sort | head -n 1)
[[ -f $ldm_wall ]] || ldm_wall=/dev/null

sudo -n /usr/local/bin/lightdm-rice "$gtk_theme" "$gtk_icons" "$gtk_cursor" < "$ldm_wall"
