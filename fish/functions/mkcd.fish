function mkcd --description "Create a directory (including parents) and cd into it"
    if test (count $argv) -ne 1
        echo "Usage: mkcd <directory>" >&2
        return 1
    end
    mkdir -p -- $argv[1]; and cd -- $argv[1]
end
