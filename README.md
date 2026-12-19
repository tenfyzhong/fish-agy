# fish-agy

为 Antigravity CLI（`agy`）提供 Fish 的 Tab 补全。补全规则基于 `agy 1.5.31`，按 Tab 时不会启动 `agy`。模型名、项目名、会话 ID 和已安装插件名需要手动输入。

## 试用

在仓库根目录的 Fish 会话中运行以下命令，立即加载补全并查看执行模式的候选值。

```fish
source completions/agy.fish
complete -C 'agy --mode '
```

在命令行输入下表中的内容，留一个空格再按 Tab。

| 输入 | 补全内容 |
| --- | --- |
| `agy` | 顶层子命令，如 `acp`、`conversations`、`mcp`、`plugin` |
| `agy --mode` | `accept-edits`、`auto`、`plan` |
| `agy --effort` | `none`、`low`、`medium`、`high`、`xhigh`、`max` |
| `agy --add-dir` | 本地目录 |
| `agy conversations list --sort` | `age`、`size` |
| `agy mcp add --type` | `http`、`stdio` |
| `agy plugin import` | `claude`、`gemini` |
| `agy remote-control` | `start`、`status`、`stop` |

查看选项时，输入 `agy plugins validate --` 后直接按 Tab，即可看到 `--strict`、`--json` 和 `--help`。`plugins` 和 `plugin` 共用补全规则。`agy mcp add` 的选项需要写在服务器名称前。

## 安装

使用 [Fisher](https://github.com/jorgebucaran/fisher) 从本地仓库安装，在仓库根目录运行以下命令。

```fish
fisher install $PWD
```

也可以手动复制补全文件。新开 Fish 会话后，输入 `agy` 并按空格和 Tab 即可使用。

```fish
mkdir -p "$__fish_config_dir/completions"
cp -i completions/agy.fish "$__fish_config_dir/completions/agy.fish"
```

## 测试

在仓库根目录运行以下命令。测试直接加载本地文件，通过 Fish 的 `complete -C` 检查候选项，无需安装插件或登录账号。

```fish
fish --no-config tests/agy.fish
```
