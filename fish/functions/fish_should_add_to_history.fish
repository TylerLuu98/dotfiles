function fish_should_add_to_history --description "Filter secrets and noisy short commands from Fish history"
    set -l cmd (string trim -- "$argv")

    # Skip empty commands
    if test -z "$cmd"
        return 1
    end

    # Skip noisy single-word navigation/housekeeping commands
    switch $cmd
        case ls ll la lt l. c clear pwd exit reload history '..' '...' '....'
            return 1
    end

    # Skip commands containing likely secrets, tokens, or credentials
    if string match -qir '(TOKEN|SECRET|PASSWORD|PASSWD|API_KEY|ACCESS_KEY|PRIVATE_KEY|CLIENT_SECRET)\s*=' -- "$cmd"
        return 1
    end

    if string match -qir '(Authorization:\s*(Bearer|Basic)|--password[= ]|-p\s*[^-])' -- "$cmd"
        return 1
    end

    return 0
end
