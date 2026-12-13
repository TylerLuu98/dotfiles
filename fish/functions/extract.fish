function extract --description "Universal archive extractor"
    if test (count $argv) -lt 1
        echo "Usage: extract <archive> [archive ...]" >&2
        return 1
    end

    for file in $argv
        if not test -f "$file"
            echo "extract: '$file' is not a valid file" >&2
            continue
        end

        switch $file
            case '*.tar.bz2' '*.tbz2'
                tar -xjf "$file"
            case '*.tar.gz' '*.tgz'
                tar -xzf "$file"
            case '*.tar.xz' '*.txz'
                tar -xJf "$file"
            case '*.tar.zst' '*.tzst'
                tar --zstd -xf "$file"
            case '*.tar'
                tar -xf "$file"
            case '*.bz2'
                bunzip2 "$file"
            case '*.gz'
                gunzip "$file"
            case '*.xz'
                unxz "$file"
            case '*.zst'
                unzstd "$file"
            case '*.zip' '*.jar' '*.war'
                unzip "$file"
            case '*.7z'
                7z x "$file"
            case '*.rar'
                unrar x "$file"
            case '*'
                echo "extract: unsupported format '$file'" >&2
                return 1
        end
    end
end
