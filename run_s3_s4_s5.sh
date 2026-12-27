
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
