## step 1 -- installing basic packages required 

sudo zypper refresh
sudo zypper install git curl unzip rofi \
    papirus-icon-theme xfce4-panel-profiles


## note  picom nitrogen alacritty  are optional so you can add it or not 
## dunst is also optional 

## step 2 -- installing  required fonts 

sudo zypper install jetbrains-mono-fonts fontawesome-fonts

fc-cache -fv

## note : Download a Nerd Font (like Iosevka or JetBrainsMono) from nerdfonts.com, unzip it into ~/.local/share/fonts/, and rebuild your font cache:

## step 3 - Grab Archcraft’s GTK Themes and Icons

#git clone https://github.com/archcraft-os/archcraft-themes.git /tmp/archcraft-themes

## ONCE done properly put it into local theme folder 

#mkdir -p ~/.local/share/themes


## step 4 -  Archcraft's Icon Themes


#git clone https://github.com/archcraft-os/archcraft-icons.git /tmp/archcraft-icons
#mkdir -p ~/.local/share/icons
# Copy your preferred icon folder(s) into ~/.local/share/icons/
## just like step 3 ;  step 4 can be done 

## step 3 - Grab & Auto-Install Archcraft GTK Themes
mkdir -p ~/.local/share/themes
rm -rf /tmp/archcraft-themes
git clone --depth=1 https://github.com/archcraft-os/archcraft-themes.git /tmp/archcraft-themes

find /tmp/archcraft-themes -name "index.theme" -exec dirname {} \; | sort -u | while read -r dir; do
  cp -rn "$dir" ~/.local/share/themes/
done
rm -rf /tmp/archcraft-themes

## step 4 - Grab & Auto-Install Archcraft Icon Themes
mkdir -p ~/.local/share/icons
rm -rf /tmp/archcraft-icons
git clone --depth=1 https://github.com/archcraft-os/archcraft-icons.git /tmp/archcraft-icons

find /tmp/archcraft-icons -name "index.theme" -exec dirname {} \; | sort -u | while read -r dir; do
  cp -rn "$dir" ~/.local/share/icons/
done
rm -rf /tmp/archcraft-icons

# Refresh icon caches
for dir in ~/.local/share/icons/*; do
  [ -f "$dir/index.theme" ] && gtk-update-icon-cache -f -t "$dir" 2>/dev/null || true
done

## verifying 3 & 4 

echo "Themes: $(ls -1 ~/.local/share/themes/*/index.theme 2>/dev/null | wc -l)"
echo "Icons:  $(ls -1 ~/.local/share/icons/*/index.theme 2>/dev/null | wc -l)"

## step 5 -- setting up rofi 

git clone --depth=1 https://github.com/adi1090x/rofi.git /tmp/rofi
cd /tmp/rofi
chmod +x setup.sh
./setup.sh

## what it does 

##The script automatically does three things:

  ##  Copies fonts (including Iosevka Nerd Font and JetBrains Mono Nerd Font) to ~/.local/share/fonts/ and runs fc-cache.

  ##  Copies all launcher, powermenu, and applet configs/scripts to ~/.config/rofi/.

  ##  Backs up any existing ~/.config/rofi directory if you had one.




## step 6 

copy the runner sript  / switcher script 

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

## step 7 -- optional  (grabbing wallpaper ) 

git clone https://github.com/archcraft-os/archcraft-wallpapers.git ~/Pictures/archcraft-wallpapers



##  run fixer script if something is broken 