#!/usr/bin/env bash
export DISPLAY="${DISPLAY:-:0}"

apply_preset() {
  local gtk="$1"
  local wm="$2"
  local icon="$3"
  local font="$4"
  local wall="$5"

  xfconf-query -c xsettings -p /Net/ThemeName -s "$gtk"
  xfconf-query -c xfwm4 -p /general/theme -s "$wm"
  xfconf-query -c xsettings -p /Net/IconThemeName -s "$icon"
  xfconf-query -c xsettings -p /Gtk/FontName -s "$font"

  # Set wallpaper on all connected monitors/workspaces in Xfce
  if [ -f "$wall" ]; then
    xfconf-query -c xfce4-desktop -l | grep "last-image" | while read -r prop; do
      xfconf-query -c xfce4-desktop -p "$prop" -s "$wall"
    done
  fi
}

choice=$(printf "Nord\nDracula\nGruvbox\nCatppuccin\nForest\nManhattan" \
  | rofi -dmenu -i -p "Archcraft Preset")

case "$choice" in
  "Nord")
    apply_preset "Nordic" "Nordic" "Nordzy" "JetBrainsMono Nerd Font 10" \
      "$HOME/Pictures/archcraft-wallpapers/nord.jpg"
    ;;
  "Dracula")
    apply_preset "Dracula" "Dracula" "Papirus-Dark" "JetBrainsMono Nerd Font 10" \
      "$HOME/Pictures/archcraft-wallpapers/dracula.jpg"
    ;;
  "Gruvbox")
    apply_preset "Gruvbox" "Gruvbox" "Gruvbox" "Iosevka Nerd Font 10" \
      "$HOME/Pictures/archcraft-wallpapers/gruvbox.jpg"
    ;;
  "Catppuccin")
    apply_preset "Catppuccin-Mocha" "Catppuccin-Mocha" "Papirus-Dark" "JetBrainsMono Nerd Font 10" \
      "$HOME/Pictures/archcraft-wallpapers/catppuccin.jpg"
    ;;
esac