# Match the command path after global options, including values like --model mcp.
function __fish_agy_at
    set -l path $argv
    set -l tokens (commandline -opc)[2..]
    contains -- -- $tokens; and return 1
    # The empty token fills a pending option value while Fish completes it.
    argparse -s 'add-dir=+' 'agent=' c/continue 'r/conversation=' resume= \
        dangerously-skip-permissions disable-slash-commands effort= input-format= \
        json-schema= log-file= mode= model= new-project output-format= 'p/print=' \
        print-timeout= project= prompt= 'i/prompt-interactive=' remote-agent \
        remote-control sandbox settings= -- $tokens '' 2>/dev/null; or return 1
    if set -q argv[1]; and test -z "$argv[-1]"
        set -e argv[-1]
    end

    # After the server name, even --help belongs to the server command.
    if test "$argv[1] $argv[2]" = 'mcp add'
        set -l server_args $argv[3..]
        argparse -s 'e/env=+' 'H/header=+' 't/type=' -- $server_args '' 2>/dev/null; or return 1
        test -z "$argv[1]"; or return 1
        set argv mcp add
    end
    if test "$path[1]" = '*'
        return 0
    end

    if not set -q path[1]
        not set -q argv[1]
        return
    end
    set -q argv[1]; or return 1
    if test "$argv[1]" = plugins
        set argv[1] plugin
    end
    test "$argv[1]" = "$path[1]"; or return 1
    if not set -q path[2]
        not set -q argv[2]; or string match -q -- '-*' "$argv[2]"
        return
    end
    set -q argv[2]; and contains -- "$argv[2]" $path[2..]; or return 1

    if test "$argv[1] $argv[2]" = 'plugin import'
        not set -q argv[3]
        return
    end
    return 0
end

complete -c agy -f
complete -c agy -n "__fish_agy_at '*'" -s h -l help -d 'Show help'
set -l root __fish_agy_at
set -l commands '__fish_agy_at; or __fish_agy_at help'
complete -c agy -n $commands -a acp -d 'Start the Agent Client Protocol server'
complete -c agy -n $commands -a 'agent agents' -d 'List available agents'
complete -c agy -n $commands -a changelog -d 'Show release notes'
complete -c agy -n $commands -a conversations -d 'Manage saved conversations'
complete -c agy -n $root -a help -d 'Show subcommand help'
complete -c agy -n $commands -a install -d 'Configure paths and shell settings'
complete -c agy -n $commands -a login -d 'Sign in'
complete -c agy -n $commands -a logout -d 'Sign out and clear credentials'
complete -c agy -n $commands -a mcp -d 'Manage MCP servers'
complete -c agy -n $commands -a mic-serve -d 'Share this microphone with another host'
complete -c agy -n $commands -a models -d 'List available models'
complete -c agy -n $commands -a 'plugin plugins' -d 'Manage plugins'
complete -c agy -n $commands -a remote-control -d 'Manage Remote Control'
complete -c agy -n $commands -a update -d 'Update the CLI'
complete -c agy -n $commands -a usage -d 'Show account quota usage'

complete -c agy -n $root -l version -d 'Show the CLI version'
complete -c agy -n $root -s c -l continue -d 'Continue the latest conversation'
complete -c agy -n $root -s r -l conversation -l resume -x -d 'Resume a conversation by ID'
complete -c agy -n $root -s p -l print -l prompt -x -d 'Run one prompt and print the response'
complete -c agy -n $root -s i -l prompt-interactive -x -d 'Start an interactive session with a prompt'
complete -c agy -n $root -l disable-slash-commands -d 'Disable command and skill expansion in print mode'
complete -c agy -n $root -l effort -x -a 'none low medium high xhigh max' -d 'Reasoning effort'
complete -c agy -n $root -l input-format -x -a 'text stream-json' -d 'Print mode input format'
complete -c agy -n $root -l json-schema -rF -d 'JSON schema or schema file'
complete -c agy -n $root -l mode -x -a 'accept-edits auto plan' -d 'Execution mode'
complete -c agy -n $root -l model -x -d 'Session model'
complete -c agy -n $root -l new-project -d 'Create a project for this session'
complete -c agy -n $root -l print-timeout -x -d 'Print timeout (0 waits for completion)'
complete -c agy -n $root -l project -x -d 'Project ID or name'
complete -c agy -n $root -l remote-agent -d 'Run conversations using remote agents'
complete -c agy -n $root -l remote-control -d 'Connect to Remote Control at startup'
complete -c agy -n $root -l settings -rF -d 'Session settings as JSON or a file'
complete -c agy -n '__fish_agy_at; or __fish_agy_at usage' -l output-format -x -a 'text json stream-json' -d 'Output format'
complete -c agy -n '__fish_agy_at usage' -l json -d 'Print usage as JSON'

set -l session '__fish_agy_at; or __fish_agy_at acp'
complete -c agy -n $session -l add-dir -x -a '(__fish_complete_directories)' -d 'Add a workspace directory'
complete -c agy -n $session -l agent -x -d 'Session agent'
complete -c agy -n $session -l dangerously-skip-permissions -d 'Approve all tool requests without prompting'
complete -c agy -n $session -l log-file -rF -d 'Log file path'
complete -c agy -n $session -l sandbox -d 'Enable sandbox terminal restrictions'

set -l acp '__fish_agy_at acp'
complete -c agy -n $acp -l app-data-dir -l app_data_dir -x -a '(__fish_complete_directories)' -d 'Application data directory'
complete -c agy -n $acp -l cli_dir_name -x -d 'CLI settings and logs subdirectory'
complete -c agy -n $acp -l cli_log_file -rF -d 'ACP log file path'
complete -c agy -n $acp -l cloud_code_endpoint -x -d 'CCPA API URL'
complete -c agy -n $acp -l disable-telemetry -l disable_telemetry -d 'Disable telemetry'
complete -c agy -n $acp -l gemini-dir -l gemini_dir -x -a '(__fish_complete_directories)' -d 'Gemini data directory'
complete -c agy -n $acp -l ide-mcp-port -l ide_mcp_port -x -d 'Host IDE MCP port'
complete -c agy -n $acp -l include-default-customizations -d 'Include default customizations'
complete -c agy -n $acp -l is_google3_workspace -l is_google_internal -d 'Run in a Google workspace'
complete -c agy -n $acp -l login -d 'Log in interactively and exit'
complete -c agy -n $acp -l override_user_agent_name -x -d 'HTTP user agent name'
complete -c agy -n $acp -l process-per-session -d 'Isolate each session in a worker'
complete -c agy -n $acp -l stdio -d 'Use stdio JSON-RPC'
complete -c agy -n $acp -l use_stubby_auth -d 'Use LOAS authentication'
complete -c agy -n $acp -l worker -d 'Serve a single ACP worker session'

complete -c agy -n '__fish_agy_at install' -l dir -x -a '(__fish_complete_directories)' -d 'Directory to add to PATH'
complete -c agy -n '__fish_agy_at install' -l skip-aliases -d 'Keep existing shell aliases'
complete -c agy -n '__fish_agy_at install' -l skip-path -d 'Leave PATH unchanged'
complete -c agy -n '__fish_agy_at login' -l no-browser -d 'Print the sign-in URL'
complete -c agy -n '__fish_agy_at login' -l status -d 'Check sign-in status'
complete -c agy -n '__fish_agy_at mic-serve' -l addr -x -d 'Listen address'

set -l conversations '__fish_agy_at conversations'
complete -c agy -n $conversations -a list -d 'Show conversations and disk usage'
complete -c agy -n $conversations -a clean -d 'Delete selected conversations'
complete -c agy -n $conversations -a compact -d 'Shrink idle conversations and keep backups'
complete -c agy -n "$conversations list" -l limit -x -d 'Maximum results (0 for all)'
complete -c agy -n "$conversations list" -l sort -x -a 'size age' -d 'Sort order'
complete -c agy -n "$conversations clean compact" -l dry-run -d 'Preview without changing files'
complete -c agy -n "$conversations clean compact" -s y -l yes -d 'Skip confirmation'
complete -c agy -n "$conversations clean" -l keep-recent -x -d 'Number of recent conversations to keep'
complete -c agy -n "$conversations clean" -l min-size -x -d 'Minimum size (e.g. 50MB)'
complete -c agy -n "$conversations clean" -l older-than -x -d 'Minimum age (e.g. 30d)'
complete -c agy -n "$conversations compact" -l delete-backups -d 'Delete pre-compaction backups'
complete -c agy -n "$conversations compact" -l undo -d 'Restore conversations from backups'

set -l mcp '__fish_agy_at mcp'
complete -c agy -n $mcp -a add -d 'Add or update an MCP server'
complete -c agy -n $mcp -a remove -d 'Remove an MCP server'
complete -c agy -n $mcp -a list -d 'List configured MCP servers'
complete -c agy -n $mcp -a enable -d 'Enable an MCP server'
complete -c agy -n $mcp -a disable -d 'Disable an MCP server'
complete -c agy -n "$mcp add" -s e -l env -x -d 'Environment variable (KEY=value)'
complete -c agy -n "$mcp add" -s H -l header -x -d 'HTTP header (Key: Value)'
complete -c agy -n "$mcp add" -s t -l type -x -a 'stdio http' -d 'Server type'

set -l plugin '__fish_agy_at plugin'
complete -c agy -n $plugin -a list -d 'List installed plugins'
complete -c agy -n $plugin -a import -d 'Import plugins'
complete -c agy -n $plugin -a install -d 'Install a plugin'
complete -c agy -n $plugin -a uninstall -d 'Uninstall a plugin'
complete -c agy -n $plugin -a enable -d 'Enable a plugin'
complete -c agy -n $plugin -a disable -d 'Disable a plugin'
complete -c agy -n $plugin -a validate -d 'Check a plugin manifest and files'
complete -c agy -n $plugin -a link -d 'Generate a marketplace link'
complete -c agy -n $plugin -a help -d 'Show plugin help'
complete -c agy -n "$plugin import" -a 'gemini claude' -d 'Plugin source'
complete -c agy -n "$plugin list validate" -l json -d 'Print JSON'
complete -c agy -n "$plugin validate" -l strict -d 'Fail on warnings'
complete -c agy -n "$plugin validate install" -F

set -l remote '__fish_agy_at remote-control'
complete -c agy -n $remote -a start -d 'Register and start the daemon'
complete -c agy -n $remote -a status -d 'Show daemon status'
complete -c agy -n $remote -a stop -d 'Stop and unregister the daemon'
complete -c agy -n "$remote start" -l name -x -d 'Machine display name'
complete -c agy -n "$remote start" -l session -d 'Stop the daemon at logout'
