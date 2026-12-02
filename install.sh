#!/bin/sh
set -e

echo "Installing dependencies..."
if command -v pkg >/dev/null; then
    doas pkg install -y alacritty polybar rofi picom feh xdotool starship fastfetch kf6-breeze-icons
elif command -v pacman >/dev/null; then
    sudo pacman -S --needed --noconfirm alacritty polybar rofi picom feh xdotool starship fastfetch breeze-icons
elif command -v apt >/dev/null; then
    sudo apt update && sudo apt install -y alacritty polybar rofi picom feh xdotool fastfetch breeze-icon-theme
elif command -v dnf >/dev/null; then
    sudo dnf install -y alacritty polybar rofi picom feh xdotool fastfetch breeze-icon-theme
elif command -v xbps-install >/dev/null; then
    sudo xbps-install -Sy alacritty polybar rofi picom feh xdotool starship fastfetch breeze-icons
fi

echo "Copying configs..."
mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/Pictures"
cp -r .config/* "$HOME/.config/"
cp -r .local/bin/* "$HOME/.local/bin/" 2>/dev/null || true
chmod +x "$HOME/.local/bin/"* 2>/dev/null || true
cp wallpapers/tree.jpg "$HOME/Pictures/tree.jpg"

feh --bg-fill "$HOME/Pictures/tree.jpg"

cat << 'XEOF' > "$HOME/.xprofile"
export PATH="$HOME/.local/bin:$PATH"
"$HOME/.fehbg" &
picom -b &
polybar dock >/dev/null 2>&1 &
XEOF

echo "Done! Copy vxwm/config.h & vxwm/modules.h into your vxwm source and run 'make clean install'."
