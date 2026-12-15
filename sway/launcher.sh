#!/run/current-system/sw/bin/zsh

# Simple list of applications including our custom scripts
apps="thunar
blueman
virt-manager
pavucontrol
printer-settings
nm-connection-editor
file-roller
vlc
prismlauncher
kiwix
gimp
firefox
lmstudio
rustdesk
veloren
thunderbird"

# Show menu and get selection
selection=$(echo "$apps" | wofi --show dmenu --prompt "Launch:")

# Execute based on selection
case "$selection" in
    "thunar")
        exec thunar
        ;;
    "blueman")
        exec blueman-manager
        ;;
    "virt-manager")
        exec virt-manager
        ;;
    "pavucontrol")
        exec pavucontrol
        ;;

    "printer-settings")
        exec system-config-printer
        ;;
    "nm-connection-editor")
        exec nm-connection-editor
        ;;
    "file-roller")
        exec file-roller
        ;;
    "vlc")
        exec vlc
        ;;
    "prismlauncher")
        exec nvidia-offload prismlauncher
        ;;
    "kiwix")
        exec kiwix-desktop
        ;;
    "gimp")
        exec gimp
        ;;
    "firefox")
        exec firefox
        ;;
    "lmstudio")
        exec appimage-run ~/Downloads/LM-Studio-0.4.12-1-x64.AppImage
        ;;
    "rustdesk")
        exec rustdesk
        ;;
    "veloren")
        exec veloren-voxygen
        ;;
    "thunderbird")
        exec thunderbird 
        ;;
esac
