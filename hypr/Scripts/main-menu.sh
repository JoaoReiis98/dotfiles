#!/bin/bash

# Hyprland System Menu
# Author: Binoy Manoj
# GitHub: https://github.com/binoymanoj

# Terminal to use
TERMINAL="ghostty"
# Browser to use
BROWSER="zen"
# Bookmarks directory
BOOKMARKS_DIR="$HOME/Documents/"
BOOKMARKS_FILE="$BOOKMARKS_DIR/bookmarks.txt"

# Main menu options
show_main_menu() {
    echo "󰀻 Apps"
    echo "󱐋 Performance"
    echo "󰖩 WiFi"
    echo "󰂯 Bluetooth"
    echo "󰒓 Tools"
    echo "󰅬 Scripts"
    echo "󰒓 Task Manager"
}

# Apps menu
show_apps() {
    rofi -show drun -i
}

# Tools menu
show_tools() {
    TOOL=$(echo -e "󰹑 Screenshot Area\n󰹑 Screenshot Full\n󰈋 Color Picker" | rofi -dmenu -i -p "Tools")
    
    case "$TOOL" in
        *"Screenshot Area")
            grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +'%Y%m%d_%H%M%S').png
            ;;
        *"Screenshot Full")
            grim -o $(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name') ~/Pictures/Screenshots/$(date +'%Y%m%d_%H%M%S').png
            ;;
        *"Color Picker")
            hyprpicker -a
            ;;
    esac
}

# Performance menu
show_performance() {
    # Get current power profile
    CURRENT=$(powerprofilesctl get)
    
    # Build menu with active indicator
    MENU=""
    if [ "$CURRENT" = "performance" ]; then
        MENU+="󰓅 Performance (Active)\n"
    else
        MENU+="󰓅 Performance\n"
    fi
    
    if [ "$CURRENT" = "balanced" ]; then
        MENU+="󰾅 Balanced (Active)\n"
    else
        MENU+="󰾅 Balanced\n"
    fi
    
    if [ "$CURRENT" = "power-saver" ]; then
        MENU+="󰾆 Power Saver (Active)"
    else
        MENU+="󰾆 Power Saver"
    fi
    
    PROFILE=$(echo -e "$MENU" | rofi -dmenu -i -p "Power Profile")
    
    case "$PROFILE" in
        *"Performance"*)
            powerprofilesctl set performance
            notify-send "Power Profile" "Switched to Performance mode"
            ;;
        *"Balanced"*)
            powerprofilesctl set balanced
            notify-send "Power Profile" "Switched to Balanced mode"
            ;;
        *"Power Saver"*)
            powerprofilesctl set power-saver
            notify-send "Power Profile" "Switched to Power Saver mode"
            ;;
    esac
}

# WiFi menu
show_wifi() {
	$TERMINAL -e impala
}

# Bluetooth menu
show_bluetooth() {
	$TERMINAL -e bluetui
}

# Task Manager
show_task_manager() {
    $TERMINAL -e btop
}

# Scripts menu
show_scripts() {
    ACTION=$(echo -e "󰑓 Restart Hyprpanel\n󰑓 Reload Hyprland Config\n󰚰 Update All Packages\n󰩺 Clear Cache\n󰃨 Change Wallpaper\n󰖟 Restart Network" | rofi -dmenu -i -p "Scripts")
    
    case "$ACTION" in
        *"Restart Network")
            $TERMINAL -e bash -c "sudo systemctl restart NetworkManager; read -p 'Press enter to close...'"
            notify-send "Scripts" "Network restarted"
            ;;
    esac
}

# Main logic
CHOICE=$(show_main_menu | rofi -dmenu -i -p "System Menu")
case "$CHOICE" in
    *"Apps")
        show_apps
        ;;
    *"Tools")
        show_tools
        ;;
    *"Performance")
        show_performance
        ;;
    *"WiFi")
        show_wifi
        ;;
    *"Bluetooth")
        show_bluetooth
        ;;
    *"Task Manager")
        show_task_manager
        ;;
    *"Scripts")
        show_scripts
        ;;
esac
