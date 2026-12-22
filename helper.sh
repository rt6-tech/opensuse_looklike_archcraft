## helper 

ls ~/.local/share/themes/*/index.theme
ls ~/.local/share/icons/*/index.theme

## this identifies the themes and icons 

## rebuilding font and icon caches 

fc-cache -fv ~/.local/share/fonts
for dir in ~/.local/share/icons/*; do
  [ -f "$dir/index.theme" ] && gtk-update-icon-cache -f -t "$dir" 2>/dev/null || true
done

### runner script 


mkdir -p ~/.local/bin
cat << 'EOF' > ~/.local/bin/xfce-style-menu
#!/usr/bin/env bash
# Auto-discover installed themes, icons, and fonts for Xfce via Rofi

pick_theme() {
  find /usr/share/themes ~/.local/share/themes -maxdepth 2 -name "index.theme" 2>/dev/null \
    | awk -F'/' '{print $(NF-1)}' | sort -u \
    | rofi -dmenu -i -p "GTK Theme"
}

pick_wm() {
  find /usr/share/themes ~/.local/share/themes -maxdepth 3 -type d -name "xfwm4" 2>/dev/null \
    | awk -F'/' '{print $(NF-1)}' | sort -u \
    | rofi -dmenu -i -p "Window Borders"
}

pick_icons() {
  find /usr/share/icons ~/.local/share/icons -maxdepth 2 -name "index.theme" 2>/dev/null \
    | awk -F'/' '{print $(NF-1)}' | sort -u \
    | rofi -dmenu -i -p "Icons"
}

pick_font() {
  fc-list : family | cut -d',' -f1 | sort -u \
    | rofi -dmenu -i -p "Font Family"
}

choice=$(printf "1. GTK Theme\n2. Window Borders (xfwm4)\n3. Icon Theme\n4. System Font\n5. Match All (GTK + Borders)" \
  | rofi -dmenu -i -p "Xfce Style")

case "$choice" in
  "1. GTK Theme")
    t=$(pick_theme) && [ -n "$t" ] && xfconf-query -c xsettings -p /Net/ThemeName -s "$t"
    ;;
  "2. Window Borders (xfwm4)")
    w=$(pick_wm) && [ -n "$w" ] && xfconf-query -c xfwm4 -p /general/theme -s "$w"
    ;;
  "3. Icon Theme")
    i=$(pick_icons) && [ -n "$i" ] && xfconf-query -c xsettings -p /Net/IconThemeName -s "$i"
    ;;
  "4. System Font")
    f=$(pick_font) && [ -n "$f" ] && xfconf-query -c xsettings -p /Gtk/FontName -s "$f 10"
    ;;
  "5. Match All (GTK + Borders)")
    t=$(pick_theme)
    if [ -n "$t" ]; then
      xfconf-query -c xsettings -p /Net/ThemeName -s "$t"
      xfconf-query -c xfwm4 -p /general/theme -s "$t"
    fi
    ;;
esac
EOF
chmod +x ~/.local/bin/xfce-style-menu



## running it 

~/.local/bin/xfce-style-menu



## fixing directory ##2 


find ~/.local/share/icons/archcraft-icons-* -name "index.theme" -exec dirname {} \; | sort -u | while read -r dir; do
  mv -n "$dir" ~/.local/share/icons/
done

## CLEAN LEFTOVERS 

rm -rf ~/.local/share/icons/archcraft-icons-* \
       ~/.local/share/icons/packages \
       ~/.local/share/icons/build.sh \
       ~/.local/share/icons/LICENSE \
       ~/.local/share/icons/README.md


## rebuilding the icon cache 

for dir in ~/.local/share/icons/*; do
  [ -f "$dir/index.theme" ] && gtk-update-icon-cache -f -t "$dir" 2>/dev/null || true
done