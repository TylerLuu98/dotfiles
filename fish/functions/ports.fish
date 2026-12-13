function ports --description "Show listening TCP/UDP ports and owning processes"
    if test (count $argv) -gt 0
        ss -tulpn | rg -i -- "$argv[1]"
    else
        ss -tulpn
    end
end
