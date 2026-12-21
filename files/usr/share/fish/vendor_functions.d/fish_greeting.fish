# Oblio's greeting, on login shells only (the console, ssh). Nothing when all is well; otherwise one short note each:
#   a disk that's failing: the monthly disk check (/var/lib/oblio/disk-check, /usr/lib/oblio/disk-check) or smartd's
#     alerts of the last 30 days (/var/lib/oblio/disk-health, /etc/smartmontools/run.d/60oblio-disk-health)
#   a nearly full system disk (under 2 GB free) or /boot (under 300 MB)
#   updates waiting (/var/lib/oblio/updates, /usr/lib/oblio/update-check)
# Your own ~/.config/fish/functions/fish_greeting.fish replaces this.
function fish_greeting
    status is-login; or return

    set -l disk /var/lib/oblio/disk-check
    if test -r $disk
        set -l wrong 0
        for key in errors unrepaired device_errors
            set -l n (string match -rg "^$key=(\d+)\$" < $disk)
            test -n "$n"; and set wrong (math $wrong + $n)
        end
        if test $wrong -gt 0
            echo
            echo "  "(set_color --bold red)"The disk check found damaged data."(set_color normal)" The disk may be failing: copy your"
            echo "  important files somewhere else soon. Details: sudo btrfs scrub status /  and  sudo btrfs device stats /"
            echo
        end
    end

    set -l health /var/lib/oblio/disk-health
    if test -r $health
        set -l since (math (date +%s) - 30 \* 86400)
        for line in (string split \n < $health)
            set -l f (string split \t -- $line)
            test (count $f) -ge 4; and string match -qr '^\d+$' -- $f[3]; and test $f[3] -ge $since; or continue
            echo
            echo "  "(set_color --bold red)"A disk reports a problem: $f[1]."(set_color normal)" It may be failing: copy your important"
            echo "  files somewhere else soon. It said: $f[4]"
            echo "  Details: sudo smartctl -a $f[1]"
            echo
        end
    end

    for place in / /boot
        set -l least 2000000; set -l name "The system disk"
        test $place = /boot; and set least 300000; and set name "/boot, where the system's kernels are,"
        test $place = /boot; and not mountpoint -q /boot; and continue
        set -l free (df -k --output=avail $place 2>/dev/null | string match -r '^\s*\d+$' | string trim)
        test -n "$free"; and test $free -lt $least; or continue
        echo
        set -l amount (math --scale 1 $free / 1000000)" GB"
        test $free -lt 1000000; and set amount (math --scale 0 $free / 1000)" MB"
        echo "  "(set_color --bold)"$name is nearly full"(set_color normal)" ($amount free). Updates need room: delete"
        echo "  files you don't need, old snapshots (sudo snapper list, then sudo snapper delete NUMBER) or old kernels"
        echo "  (sudo apt autoremove)."
        echo
    end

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
