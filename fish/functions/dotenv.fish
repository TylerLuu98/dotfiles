function dotenv --description "Load environment variables from a .env file into the current shell"
    set -l env_file (test (count $argv) -ge 1; and echo $argv[1]; or echo ".env")

    if not test -f "$env_file"
        echo "dotenv: file '$env_file' not found" >&2
        return 1
    end

    set -l loaded 0
    while read -l line
        set line (string trim -- "$line")
        # Skip empty lines and comments
        if test -z "$line"; or string match -qr '^#' -- "$line"
            continue
        end
        # Strip optional leading `export `
        set line (string replace -r '^export\s+' '' -- "$line")

        if string match -qr '^[A-Za-z_][A-Za-z0-9_]*=' -- "$line"
            set -l parts (string split -m 1 '=' -- "$line")
            set -l key $parts[1]
            set -l val $parts[2]
            # Strip surrounding matching single or double quotes
            set val (string replace -r '^"(.*)"$' '$1' -- "$val")
            set val (string replace -r "^'(.*)'\$" '$1' -- "$val")
            set -gx $key "$val"
            set loaded (math $loaded + 1)
        end
    end <"$env_file"

    echo "Loaded $loaded variable(s) from $env_file"
end
