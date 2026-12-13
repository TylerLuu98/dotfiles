function fkill --description "Interactively select and kill processes using fzf"
    set -l signal (test (count $argv) -ge 1; and echo $argv[1]; or echo TERM)
    set -l pids (ps -ef | sed 1d | fzf -m --header="Select process(es) to kill (-$signal)" | awk '{print $2}')

    if test -n "$pids"
        echo "Killing PID(s): $pids with SIG$signal"
        kill -s $signal $pids
    end
end
