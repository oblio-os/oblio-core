# Oblio: reboot, shutdown and other system commands are found by everyone, not only by root. Debian leaves their folder
# out for normal users. What needs root still asks for sudo.
contains /usr/sbin $PATH; or set -gx PATH $PATH /usr/local/sbin /usr/sbin
