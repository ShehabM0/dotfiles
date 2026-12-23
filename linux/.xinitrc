#!/bin/sh

# runs automatically after you run startx
xset r rate 250 40

[ -f $HOME/.config/x11/xprofile ] && . /$HOME/.config/x11/xprofile

setxkbmap -layout us,ara -option grp:caps_toggle
picom --config ~/.config/picom/picom.conf &
xsetroot -solid "#1a1b26"
~/.local/bin/dwm-status &
exec dwm
