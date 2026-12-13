function serve --description "Start a quick local HTTP server in the current directory"
    set -l port (test (count $argv) -ge 1; and echo $argv[1]; or echo 8000)
    echo "Serving $(pwd) at http://127.0.0.1:$port"
    python3 -m http.server "$port" --bind 127.0.0.1
end
