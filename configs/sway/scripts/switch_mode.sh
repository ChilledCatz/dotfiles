#!/bin/bash

CONFIG_DIR="$HOME/.config/sway"
WAYBAR_CONFIG_DIR="$HOME/.config/waybar"
CURRENT_TARGET=$(readlink "$CONFIG_DIR/config")

if [[ "$CURRENT_TARGET" == *config.work ]]; then
    ln -sf "$CONFIG_DIR/config.play" "$CONFIG_DIR/config"
    ln -sf "$WAYBAR_CONFIG_DIR/config_play.jsonc" "$WAYBAR_CONFIG_DIR/config.jsonc"
    ln -sf "$WAYBAR_CONFIG_DIR/style_play.css" "$WAYBAR_CONFIG_DIR/style.css"
    killall -SIGUSR2 waybar
else
    ln -sf "$CONFIG_DIR/config.work" "$CONFIG_DIR/config"
    ln -sf "$WAYBAR_CONFIG_DIR/config_work.jsonc" "$WAYBAR_CONFIG_DIR/config.jsonc"
    ln -sf "$WAYBAR_CONFIG_DIR/style_work.css" "$WAYBAR_CONFIG_DIR/style.css"
    killall -SIGUSR2 waybar
fi

swaymsg reload
