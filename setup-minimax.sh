#!/usr/bin/env bash
# 在 Codespaces 里重装 MiniMax 相关扩展、中文语言包和环境变量
set -e

echo "== 1/3 安装扩展 =="
for ext in \
  ms-ceintl.vscode-language-pack-zh-hans \
  DenizhanDaklr.minimax-vscode \
  klarkxy.minimax-vscode-copilot \
  jochenyang.minimax-status-vscode \
  maxv.minimax-use \
  Continue.continue
do
  code --install-extension "$ext" --force || echo "跳过 $ext"
done

echo "== 2/3 写入环境变量 =="
touch ~/.bashrc
if ! grep -q "MINIMAX_API_HOST" ~/.bashrc; then
  {
    echo ""
    echo "# ---- MiniMax ----"
    echo "export MINIMAX_API_KEY=\"\${MINIMAX_API_KEY:-}\""
    echo "export MINIMAX_API_HOST=https://api.minimax.io"
    echo "export ANTHROPIC_BASE_URL=https://api.minimax.io/anthropic"
    echo "export ANTHROPIC_AUTH_TOKEN=\"\${MINIMAX_API_KEY}\""
    echo "export ANTHROPIC_MODEL=MiniMax-M4"
    echo "export OPENAI_BASE_URL=https://api.minimax.io/v1"
    echo "export OPENAI_API_KEY=\"\${MINIMAX_API_KEY}\""
    echo "export OPENAI_MODEL=MiniMax-M4"
  } >> ~/.bashrc
  echo "已写入 ~/.bashrc"
else
  echo "~/.bashrc 已有配置，跳过"
fi

echo "== 3/3 写 Continue 配置 =="
mkdir -p ~/.continue
if [ -n "$MINIMAX_API_KEY" ]; then
  printf '%s\n' "MINIMAX_API_KEY=$MINIMAX_API_KEY" > ~/.continue/.env
  chmod 600 ~/.continue/.env
  echo "已写 ~/.continue/.env"
else
  echo "没拿到 MINIMAX_API_KEY，请先在 Codespaces 秘密里配置"
fi

echo "完成。执行 Ctrl+Shift+P -> Developer: Reload Window 后生效。"
