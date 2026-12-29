# MiniMax 在 Codespaces 里的配置与用法

> 这份说明是给零基础看的。代码空间（Codespace）已经接好 MiniMax，Key 不写在仓库里。

## 一、现在的状态

| 项目 | 状态 |
|---|---|
| MiniMax Key | 已存进 VS Code SecretStorage（名称：codespace），并写入容器 `~/.bashrc` |
| Codespaces 秘密 | `MINIMAX_API_KEY`（可见范围：1 个仓库），重建代码空间后仍然可用 |
| MiniMax 扩展 | `DenizhanDaklr.minimax-vscode`、`klarkxy.minimax-vscode-copilot`、`jochenyang.minimax-status-vscode`、`maxv.minimax-use` |
| Continue | 已装，`~/.continue/config.yaml` 里配好 MiniMax-M4 / M3.1-Flash |
| VS Code 界面 | 中文（`ms-ceintl.vscode-language-pack-zh-hans`） |

## 二、可用的模型和地址

| 协议 | 地址 | 模型 |
|---|---|---|
| Anthropic 兼容 | `https://api.minimax.io/anthropic` | `MiniMax-M4` |
| OpenAI 兼容 | `https://api.minimax.io/v1` | `MiniMax-M4`、`MiniMax-M3.1-Flash` |

容器里已设好的环境变量（新开终端即生效）：

```bash
MINIMAX_API_KEY=...        MINIMAX_API_HOST=https://api.minimax.io
ANTHROPIC_BASE_URL=https://api.minimax.io/anthropic
ANTHROPIC_AUTH_TOKEN=...    ANTHROPIC_MODEL=MiniMax-M4
OPENAI_BASE_URL=https://api.minimax.io/v1
OPENAI_API_KEY=...          OPENAI_MODEL=MiniMax-M4
```

## 三、一个必须知道的限制

**远程代码空间里，Copilot 聊天的模型下拉不接受自带密钥（BYOK）**，所以 MiniMax 不会出现在 Copilot 的模型列表里——这不是没配好，是 GitHub 对远程环境的规定。

要用 MiniMax，走下面两条路：

1. **Continue 面板**（左侧边栏 Continue 图标）→ 模型选 MiniMax-M4 → 直接聊天。
2. **终端里任何 CLI**（Claude Code、Codex、Aider、脚本）→ 读上面那组环境变量即可。

## 四、自检命令（复制到终端跑）

```bash
curl -s https://api.minimax.io/anthropic/v1/messages \
  -H "x-api-key: $ANTHROPIC_AUTH_TOKEN" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{"model":"MiniMax-M4","max_tokens":64,"messages":[{"role":"user","content":"说“准备好了”"}]}'
```

返回 `"text":"..."` 就说明链路通了。

## 五、重建代码空间后重新装

```bash
cd ~/workspaces/-
bash setup-minimax.sh
```

脚本做三件事：装 4 个 MiniMax 扩展 + 中文语言包；把环境变量写回 `~/.bashrc`；写好 Continue 的 `~/.continue/config.yaml`。

## 六、常见问题

- **状态栏出现 MiniMax 警告或「未配置」**：在远程代码空间里属于正常，忽略即可，不影响 Continue 面板和终端。三条提示的来历：
  - `klarkxy.minimax-vscode-copilot`（提示运行 `MiniMax: Set API Key`）和 `DenizhanDaklr.minimax-vscode`（提示在设置里配令牌计划密钥）：这两个扩展的作用是把 MiniMax 模型加进 Copilot 聊天的模型下拉，而远程代码空间不支持自带密钥（BYOK），装了也用不上。
  - `maxv.minimax-use`：只显示额度，需要 API Key + Group ID（设置项 `minimax.groupId`），缺一个就报未配置。
  - 真正在用的是 `jochenyang.minimax-status-vscode`（状态栏显示 `codespace 5小时 x% · 周 x%`）和 Continue。
- **想补 Key**：命令面板（Ctrl+Shift+P）搜 `MiniMax`，按对应扩展自己的提示填；额度类扩展在「设置」里填，别填进命令面板的输入框。
- **报 400**：`MiniMax-M4-Highspeed` 只认按量付费 Key，Token Plan 的 Key 用不了；换 `MiniMax-M4` 或 `MiniMax-M3.1-Flash`。
- **代码空间停机**：空闲 30 分钟自动停，容器里的文件不丢；保留期 30 天。只有「重建」才会清空容器。
