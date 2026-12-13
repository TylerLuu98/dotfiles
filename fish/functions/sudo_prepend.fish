function sudo_prepend --description "Toggle sudo at the start of the current (or previous) command line"
    set -l cmd (commandline)
    if test -z "$cmd"
        commandline -r "sudo $history[1]"
    else if string match -qr '^sudo ' -- "$cmd"
        commandline -r (string replace -r '^sudo ' '' -- "$cmd")
    else
        commandline -r "sudo $cmd"
    end
    commandline -f repaint
end
