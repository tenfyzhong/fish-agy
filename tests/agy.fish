# Run from the repository root with fish --no-config tests/agy.fish.
set -g fish_complete_path
source completions/agy.fish; or exit 1
set -g failures 0

function check -a line
    set -l actual (complete -C "$line" | string split -f 1 \t)
    for item in $argv[2..]
        if string match -q '!*' -- "$item"
            set item (string sub -s 2 -- "$item")
            contains -- "$item" $actual; or continue
            echo "Unexpected '$item' for '$line'" >&2
        else
            contains -- "$item" $actual; and continue
            echo "Missing '$item' for '$line'" >&2
        end
        set -g failures (math $failures + 1)
    end
end

check 'agy ' acp agent agents changelog conversations help install login logout mcp mic-serve models plugin plugins remote-control update usage '!README.md'
check 'agy -' -h --help --version -p --prompt -i --prompt-interactive -c --continue -r --resume --conversation --model --project --sandbox '!--json'
check 'agy --mode ' accept-edits auto plan '!mcp'
check 'agy --effort ' none low medium high xhigh max
check 'agy --input-format ' text stream-json '!json'
check 'agy --output-format=j' --output-format=json
check 'agy --add-dir ' completions/ '!README.md'
check 'agy --settings ' README.md '!plugin'
check 'agy -p ' '!README.md' '!mcp'
check 'agy --model mcp --sandbox ' plugin '!add'
check 'agy --mode plan mcp ' add remove list enable disable '!plugin'
check 'agy mcp add -' -H --header -e --env -t --type '!--mode'
check 'agy mcp add --env A=B -t ' stdio http
check 'agy mcp add server --' '!--type' '!--header' '!--help'
check 'agy mcp add server -- docker --' '!--help' '!--type'
check 'agy mcp list --' --help '!--sort' '!--json'
check 'agy conversations ' list clean compact
check 'agy conversations list --sort ' size age
check 'agy conversations compact --' --dry-run --undo --delete-backups '!--older-than'
check 'agy conversations clean -' -y --yes --keep-recent --older-than --min-size '!--undo'
check 'agy plugin ' install import validate link help
check 'agy plugins validate --' --strict --json '!--mode'
check 'agy plugin import ' claude gemini
check 'agy plugin import gemini ' '!claude' '!gemini'
check 'agy plugin list --' --json '!--strict'
check 'agy plugin validate ' README.md
check 'agy remote-control ' start stop status
check 'agy remote-control start --' --session --name
check 'agy login --' --no-browser --status '!--session'
check 'agy login --no-browser --' --status
check 'agy acp --stdio --' --sandbox --process-per-session
check 'agy install --' --dir --skip-path --skip-aliases
check 'agy acp --' --ide-mcp-port --ide_mcp_port --stdio --app-data-dir --log-file
check 'agy usage --output-format ' text json stream-json
check 'agy help ' plugin mcp '!help'

test $failures -eq 0
