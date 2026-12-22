Because Archcraft is an Arch-based distribution, you cannot install its `.pkg.tar.zst` packages directly on openSUSE Tumbleweed. However, Archcraft's themes, icons, fonts, and window aesthetics are open-source and hosted on GitHub, so you can easily pull them in manually and pair them with openSUSE's native packages (`zypper`).

---

### 1. Install Required Tools and Base Packages

Open your terminal and install the core utilities needed for fetching themes, setting wallpapers, using a modern launcher (like Rofi, which gives Archcraft its signature look), and handling compositing:

```bash
sudo zypper refresh
sudo zypper install git curl unzip rofi picom nitrogen alacritty \
    papirus-icon-theme xfce4-panel-profiles

```

*(If you prefer a different terminal or icon pack, you can swap them out later.)*

---

### 2. Grab Archcraft’s GTK Themes and Icons

Archcraft publishes its exact GTK themes and icon themes on GitHub.

**Clone the Archcraft Themes repository:**

```bash
git clone https://github.com/archcraft-os/archcraft-themes.git /tmp/archcraft-themes

```

**Copy the themes you want to your local themes folder:**

```bash
mkdir -p ~/.local/share/themes

```

Inside `/tmp/archcraft-themes`, you will see folders like `archcraft-gtk-theme-nordic`, `archcraft-gtk-theme-dracula`, `archcraft-gtk-theme-gruvbox`, `archcraft-gtk-theme-catppuccin`, `archcraft-gtk-theme-everforest`, etc. Copy the *inner* theme folders (the ones containing `index.theme`, `gtk-3.0`, and `xfwm4`) to `~/.local/share/themes/`. For example:

```bash
cp -r /tmp/archcraft-themes/archcraft-gtk-theme-catppuccin/files/* ~/.local/share/themes/

```

*(Check the exact subfolder structure inside each theme directory using `ls`, as some repos place files directly under the root or inside a `files/` directory.)*

**Clone Archcraft's Icon Themes (Optional):**
You can also grab their custom icon packs from GitHub:

```bash
git clone https://github.com/archcraft-os/archcraft-icons.git /tmp/archcraft-icons
mkdir -p ~/.local/share/icons
# Copy your preferred icon folder(s) into ~/.local/share/icons/

```

---

### 3. Install Archcraft’s Fonts

A huge part of Archcraft's minimal aesthetic comes from its clean typography and Nerd Font icons (used in bars and menus).

1. Install **Iosevka** or **JetBrains Mono Nerd Font** from GitHub or openSUSE repos:
```bash
sudo zypper install jetbrains-mono-fonts fontawesome-fonts

```


2. Download a Nerd Font (like `Iosevka` or `JetBrainsMono`) from [nerdfonts.com](https://www.nerdfonts.com/), unzip it into `~/.local/share/fonts/`, and rebuild your font cache:
```bash
fc-cache -fv

```



---

### 4. Apply the Theme in Xfce

1. **GTK Theme & Icons:** Open **Settings → Appearance**:
* **Style:** Select your copied Archcraft theme (e.g., *Catppuccin*, *Nordic*, or *Gruvbox*).
* **Icons:** Choose *Papirus-Dark* or the Archcraft icon pack you copied.
* **Fonts:** Set your Default Font to *JetBrains Mono* or *Iosevka* (size 9 or 10).


2. **Window Borders:** Open **Settings → Window Manager**:
* **Style:** Pick the matching Archcraft theme so your titlebars and close/maximize buttons match.
* **Button Layout:** Archcraft often uses a minimal layout (e.g., just close/maximize/minimize on the right or left, removing the app icon).



---

### 5. Replicate the Archcraft Layout & Feel

To complete the transformation from standard Xfce to the Archcraft aesthetic:

* **Wallpapers:** Grab Archcraft’s curated minimalist wallpapers from GitHub:
```bash
git clone https://github.com/archcraft-os/archcraft-wallpapers.git ~/Pictures/archcraft-wallpapers

```


Right-click your desktop → **Desktop Settings** and point it to that folder.
* **Window Effects & Rounded Corners (Picom):**
Xfce’s built-in compositor is basic. To get smooth shadows, fading, and rounded corners like Archcraft:
1. Go to **Settings → Window Manager Tweaks → Compositor** and **uncheck** *Enable display compositing*.
2. Go to **Settings → Session and Startup → Application Autostart**, click **+ Add**, and add `picom -b` (you can place a custom `picom.conf` in `~/.config/picom/` to tweak corner radius, blur, and opacity).


* **Rofi Application Launcher:**
Instead of using only the Whisker Menu, bind a keyboard shortcut (like `Super + Space` or `Alt + F1`) in **Settings → Keyboard → Application Shortcuts** to:
```bash
rofi -show drun

```


You can download Archcraft-style Rofi themes (by `adi1090x`, the creator of Archcraft) from his `rofi` GitHub repository (`[https://github.com/adi1090x/rofi](https://github.com/adi1090x/rofi)`).
* **Panel Styling:**
In **Settings → Panel**, set a slim top panel (around `28px`–`32px` height), enable dark/transparent styling, and add minimal widgets like **Workspace Switcher** (configured to show simple dots or numbers), **Clock**, and **System Tray**.

---



To get the exact Archcraft-style app launchers, power menus, and applets on openSUSE Tumbleweed Xfce, you can install **adi1090x’s Rofi collection** directly from GitHub. The repo includes an automated `setup.sh` script that installs the fonts, themes, and scripts into your user directory.

### 1. Install Prerequisites

Rofi and a few small utilities are needed so the launcher and powermenu scripts can function properly (for example, checking battery/network status or locking the screen). Run:

```bash
sudo zypper refresh
sudo zypper install git rofi bc curl dunst xfce4-screensaver

```

*(If you already installed `rofi` and `git` earlier, `zypper` will simply skip them.)*

---

### 2. Clone and Run the Installer Script

Download the repository with `--depth=1` to keep it fast, then execute the included setup script:

```bash
git clone --depth=1 https://github.com/adi1090x/rofi.git /tmp/rofi
cd /tmp/rofi
chmod +x setup.sh
./setup.sh

```

The script automatically does three things:

1. Copies **fonts** (including *Iosevka Nerd Font* and *JetBrains Mono Nerd Font*) to `~/.local/share/fonts/` and runs `fc-cache`.
2. Copies all **launcher, powermenu, and applet configs/scripts** to `~/.config/rofi/`.
3. Backs up any existing `~/.config/rofi` directory if you had one.

Once it finishes, you can clean up the temporary folder:

```bash
rm -rf /tmp/rofi

```

---

### 3. Test & Pick Your Favorite Launcher Style

The collection comes with **7 launcher types** (`type-1` through `type-7`), each containing multiple styles (`style-1`, `style-2`, etc.).

1. Open the launcher script in a text editor:
```bash
nano ~/.config/rofi/launchers/type-1/launcher.sh

```


*(Try `type-1`, `type-2`, `type-4`, or `type-6`—they cover everything from classic Archcraft popups to sleek horizontal/vertical bars.)*
2. Near the top of the file, change the `theme` variable to pick a style:
```bash
dir="$HOME/.config/rofi/launchers/type-1"
theme='style-1'

```


3. Test it directly from your terminal:
```bash
~/.config/rofi/launchers/type-1/launcher.sh

```



---

### 4. Match Your Color Scheme

Each launcher/powermenu type has a `shared/colors.rasi` file (for example, `~/.config/rofi/launchers/type-1/shared/colors.rasi`). Open it to switch between popular palettes like Catppuccin, Dracula, Gruvbox, Nord, Everforest, and more:

```bash
nano ~/.config/rofi/launchers/type-1/shared/colors.rasi

```

Uncomment the `@import` line for the color scheme you want to match your openSUSE Xfce GTK theme and comment out the default one:

```css
@import "~/.config/rofi/colors/catppuccin.rasi"

```

Save the file, and the next time you trigger Rofi, it will immediately pick up the new colors.

---

### 5. Bind Keyboard Shortcuts in Xfce

To make Rofi feel native to your desktop (replacing the Whisker Menu):

1. Open **Settings → Keyboard → Application Shortcuts**.
2. Click **+ Add** and add your **App Launcher**:
* **Command:** `/home/YOUR_USERNAME/.config/rofi/launchers/type-1/launcher.sh` *(replace `YOUR_USERNAME` with your actual username, or use `$HOME` only if launching via `sh -c`—full paths are safest in Xfce shortcuts).*
* **Shortcut:** Press `Super + Space` or `Alt + F1`.


3. *(Optional)* Click **+ Add** again to add the **Power Menu**:
* **Command:** `/home/YOUR_USERNAME/.config/rofi/powermenu/type-2/powermenu.sh`
* **Shortcut:** Press `Ctrl + Alt + Delete` or `Super + X`.



---


In Archcraft, that "auto-change theme/icons/fonts" menu isn't a built-in Xfce feature—it's a collection of shell scripts (`change-style`, or `styles/*.sh`) wired into a Rofi menu or panel launcher that calls `xfconf-query` under the hood. And if only *some* of your themes/icons/fonts showed up, it's usually because either the wrong subfolder level was copied or the font/icon cache wasn't refreshed.

Here is how to fix the missing items first, then build your own Archcraft-style Rofi theme switcher menu on openSUSE Tumbleweed Xfce.

---

### Part 1: Fix Missing Themes, Icons, and Fonts

1. **Check folder depth for GTK themes and icons**
Xfce only recognizes a theme or icon pack if `index.theme` is **exactly one folder deep** inside `~/.local/share/themes/<ThemeName>/` or `~/.local/share/icons/<IconName>/`.
```bash
ls ~/.local/share/themes/*/index.theme
ls ~/.local/share/icons/*/index.theme

```


*Verification:* Every theme/icon pack you expect to see in **Settings → Appearance** should print a matching `index.theme` line. If you see extra nesting (like `.../themes/archcraft-gtk-theme-nordic/files/Nordic/index.theme`), move the inner folder containing `index.theme` directly up to `~/.local/share/themes/` or `~/.local/share/icons/`.
2. **Rebuild font and icon caches**
```bash
fc-cache -fv ~/.local/share/fonts
for dir in ~/.local/share/icons/*; do
  [ -f "$dir/index.theme" ] && gtk-update-icon-cache -f -t "$dir" 2>/dev/null || true
done

```


*Verification:* Run `fc-list | grep -iE "jetbrains|iosevka"` to confirm your fonts appear.

---

### Part 2: Build the Archcraft-Style Rofi Theme Switcher Menu

You can replicate Archcraft's one-click switcher in about 30 lines of Bash using **Rofi** + **`xfconf-query`**. It will automatically scan every installed GTK theme, icon theme, and font on your system and apply whichever one you pick live.

1. **Create a scripts folder and the switcher script**
```bash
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

```


*Verification:* Run `~/.local/bin/xfce-style-menu` from a terminal inside your Xfce session (making sure `DISPLAY=:0` is active). Pick **1. GTK Theme** and select a theme—your windows should update immediately.
2. **Bind it to a shortcut (or add it to your Xfce Panel)**
* **Shortcut:** Open **Settings → Keyboard → Application Shortcuts → + Add**, set the command to `/home/YOUR_USERNAME/.local/bin/xfce-style-menu`, and bind it to something like `Super + Shift + T`.
* **Panel Button:** Right-click your top panel → **Panel → Add New Items → Launcher**, edit it to run `/home/YOUR_USERNAME/.local/bin/xfce-style-menu`, and pick a paintbrush/palette icon.


*Verification:* Pressing `Super + Shift + T` (or clicking the panel icon) should pop up the Rofi style switcher menu.

The entire `archcraft-icons` Git repository was copied directly into `~/.local/share/icons/`, so the actual icon themes (the folders containing `index.theme`) are buried one or two levels deeper inside `archcraft-icons-*/files/` instead of sitting directly in `~/.local/share/icons/`.

Xfce ignores them until each real icon folder sits exactly one level deep inside `~/.local/share/icons/`.

### Fix the Icon Directory Structure

1. **Move every nested icon theme folder up to `~/.local/share/icons/`**
Run this one-liner to find every `index.theme` inside the `archcraft-icons-*` folders and move its parent folder directly into `~/.local/share/icons/`:
```bash
find ~/.local/share/icons/archcraft-icons-* -name "index.theme" -exec dirname {} \; | sort -u | while read -r dir; do
  mv -n "$dir" ~/.local/share/icons/
done

```


*Verification:* Run `ls ~/.local/share/icons/*/index.theme` — you should now see direct paths like `/home/linux/.local/share/icons/Arc/index.theme` and `/home/linux/.local/share/icons/Papirus/index.theme`.
2. **Clean up the leftover repo wrapper folders and files**
Once step 1 shows your icon folders directly inside `~/.local/share/icons/`, remove the empty `archcraft-icons-*` wrapper folders and repo metadata:
```bash
rm -rf ~/.local/share/icons/archcraft-icons-* \
       ~/.local/share/icons/packages \
       ~/.local/share/icons/build.sh \
       ~/.local/share/icons/LICENSE \
       ~/.local/share/icons/README.md

```


*Verification:* Run `ls ~/.local/share/icons` — only clean icon theme names (no `archcraft-icons-*`, `build.sh`, or `README.md`) should remain.
3. **Rebuild the icon cache**
```bash
for dir in ~/.local/share/icons/*; do
  [ -f "$dir/index.theme" ] && gtk-update-icon-cache -f -t "$dir" 2>/dev/null || true
done

```


*Verification:* Open **Settings → Appearance → Icons** (or run your `~/.local/bin/xfce-style-menu` script). All of the newly extracted Archcraft icon packs will now show up in the list.

*(If you did the same thing with `archcraft-themes` inside `~/.local/share/themes/`, the exact same `find` command works there too—just swap `icons` for `themes`.)*

