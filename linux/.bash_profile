# ~/.bash_profile

# load Debian's default login setup (PATH additions, and .bashrc)
if [ -f "$HOME/.profile" ]; then
    . "$HOME/.profile"
fi

# Added by Toolbox App
export PATH="$PATH:/home/user/.local/share/JetBrains/Toolbox/scripts"

# start X automatically, only on tty1 and only if X isn't already running
if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec startx
fi
