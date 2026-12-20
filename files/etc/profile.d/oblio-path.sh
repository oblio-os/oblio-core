# Oblio: reboot, shutdown and other system commands are found by everyone, not only by root. Debian leaves their folder
# out for normal users. What needs root still asks for sudo.
case ":$PATH:" in
    *:/usr/sbin:*) ;;
    *) PATH="$PATH:/usr/local/sbin:/usr/sbin"; export PATH ;;
esac
