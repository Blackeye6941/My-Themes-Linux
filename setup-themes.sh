#!/usr/bin/env bash

create_theme() {
    local name=$1 bg=$2 surface=$3 fg=$4 accent=$5 accent2=$6 border_inactive=$7
    local c0=$8 c1=$9 c2=${10} c3=${11} c4=${12} c5=${13} c6=${14} c7=${15}
    local dir="$HOME/.config/themes/$name"
    mkdir -p "$dir"

    # 1. Hyprland (rgba format without #)
    cat <<EOF > "$dir/hyprland.conf"
\$active_border = rgba(${accent}ee) rgba(${accent2}ee) 45deg
\$inactive_border = rgba(${border_inactive}aa)
EOF

    # 2. Waybar CSS variables
    cat <<EOF > "$dir/waybar.css"
@define-color background #${bg};
@define-color surface #${surface};
@define-color foreground #${fg};
@define-color accent #${accent};
@define-color accent2 #${accent2};
EOF

    # 3. Kitty terminal colors
    cat <<EOF > "$dir/kitty.conf"
background #${bg}
foreground #${fg}
cursor #${accent}
selection_background #${surface}
selection_foreground #${fg}

color0 #${c0}
color8 #${border_inactive}
color1 #${c1}
color9 #${c1}
color2 #${c2}
color10 #${c2}
color3 #${c3}
color11 #${c3}
color4 #${c4}
color12 #${c4}
color5 #${c5}
color13 #${c5}
color6 #${c6}
color14 #${c6}
color7 #${c7}
color15 #${fg}
EOF

    # 4. Rofi RASI variables
    cat <<EOF > "$dir/rofi.rasi"
* {
    bg: #${bg};
    surface: #${surface};
    fg: #${fg};
    accent: #${accent};
    accent2: #${accent2};
}
EOF
}

# Generate the 5 palettes:
# args: name bg surface fg accent accent2 inactive black red green yellow blue magenta cyan white
create_theme "catppuccin" "1e1e2e" "313244" "cdd6f4" "cba6f7" "f5c2e7" "585b70" \
             "45475a" "f38ba8" "a6e3a1" "f9e2af" "89b4fa" "f5c2e7" "94e2d5" "bac2de"

create_theme "rose-pine"  "191724" "26233a" "e0def4" "ebbcba" "c4a7e7" "6e6a86" \
             "26233a" "eb6f92" "31748f" "f6c177" "9ccfd8" "c4a7e7" "ebbcba" "e0def4"

create_theme "everforest" "2d353b" "3d484d" "d3c6aa" "a7c080" "83c092" "56635f" \
             "475258" "e67e80" "a7c080" "dbbc7f" "7fbbb3" "d699b6" "83c092" "d3c6aa"

create_theme "gruvbox"    "282828" "3c3836" "ebdbb2" "fe8019" "fabd2f" "665c54" \
             "282828" "cc241d" "98971a" "d79921" "458588" "b16286" "689d6a" "a89984"

create_theme "nord"       "2e3440" "3b4252" "eceff4" "88c0d0" "bf616a" "4c566a" \
             "3b4252" "bf616a" "a3be8c" "ebcb8b" "81a1c1" "b48ead" "88c0d0" "e5e9f0"

echo "All 5 theme color sets generated!"

