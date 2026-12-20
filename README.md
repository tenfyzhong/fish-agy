# fish-agy

Tab completions for the Antigravity CLI (`agy`) in Fish.

The completion rules are based on `agy 1.5.31`. Fish suggests commands, options, and values without running `agy`. Enter model names, project names, conversation IDs, and installed plugin names manually.

## Try it out

From the repository root, run these commands in Fish to load the completions for the current session and list the available execution modes.

```fish
source completions/agy.fish
complete -C 'agy --mode '
```

To try an example below, type the command, add a space, and press Tab.

| Command | Suggested completions |
| --- | --- |
| `agy` | Top-level commands such as `acp`, `conversations`, `mcp`, and `plugin` |
| `agy --mode` | `accept-edits`, `auto`, `plan` |
| `agy --effort` | `none`, `low`, `medium`, `high`, `xhigh`, `max` |
| `agy --add-dir` | Local directories |
| `agy conversations list --sort` | `age`, `size` |
| `agy mcp add --type` | `http`, `stdio` |
| `agy plugin import` | `claude`, `gemini` |
| `agy remote-control` | `start`, `status`, `stop` |

To see option names, type `agy plugins validate --` and press Tab immediately after the two hyphens. Fish suggests `--strict`, `--json`, and `--help`. The `plugin` and `plugins` commands share the same completions.

For `agy mcp add`, place options before the server name.

## Installation

To install the plugin from a local checkout with [Fisher](https://github.com/jorgebucaran/fisher), run this command from the repository root.

```fish
fisher install $PWD
```

Alternatively, copy the completion file into your Fish configuration directory.

```fish
mkdir -p "$__fish_config_dir/completions"
cp -i completions/agy.fish "$__fish_config_dir/completions/agy.fish"
```

Open a new Fish session, type `agy` followed by a space, and press Tab.

## Tests

Run the tests from the repository root.

```fish
fish --no-config tests/agy.fish
```

The tests load the local completion file and check suggestions with Fish's `complete -C`. You can run them without installing the plugin or signing in.
