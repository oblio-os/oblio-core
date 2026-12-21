# Oblio: reboot, shutdown and other system commands are found by everyone, not only by root. Debian leaves their folder
# out for normal users. What needs root still asks for sudo.
contains /usr/sbin $PATH; or set -gx PATH $PATH /usr/local/sbin /usr/sbin

# Your own programs, in ~/.local/bin (where pipx and many installers put them) and ~/bin, come first, as Debian's
# ~/.profile does it for bash. fish never reads ~/.profile.
for dir in ~/bin ~/.local/bin
    test -d $dir; and not contains $dir $PATH; and set -gx PATH $dir $PATH
end
