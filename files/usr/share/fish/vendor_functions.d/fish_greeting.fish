# Oblio's greeting: one line when updates are waiting, on login shells only (the console, ssh). Nothing otherwise.
# The count comes from /var/lib/oblio/updates (/usr/lib/oblio/update-check). Your own
# ~/.config/fish/functions/fish_greeting.fish replaces this.
function fish_greeting
    status is-login; or return
    # a snapshot started to try it out isn't the place to update
    string match -q '*oblio.snapshot=*' < /proc/cmdline; and return
    set -l file /var/lib/oblio/updates
    test -r $file; or return
    set -l total (string match -rg '^total=(\d+)$' < $file)
    set -l security (string match -rg '^security=(\d+)$' < $file)
    test -n "$total"; and test $total -gt 0; or return

    set -l what "$total updates are"; set -l it them
    test $total -eq 1; and set what "1 update is"; and set it it
    set -l note ""
    test -n "$security"; and test $security -gt 0; and set note " ($security for security)"
    echo
    echo "  $what waiting$note. Install $it with "(set_color --bold)"oblio-update"(set_color normal)"."
    echo
end
