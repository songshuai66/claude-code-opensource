#!/usr/bin/env bash
# 跨平台定位 Pandoc 安装路径，输出完整路径或 "NOT_FOUND"

# 1. 先试 which
if PANDOC=$(which pandoc 2>/dev/null) && [ -n "$PANDOC" ]; then
  echo "$PANDOC"
  exit 0
fi

# 2. Windows: winget 安装路径
if [ -d "/c/Users" ]; then
  PANDOC=$(find /c/Users -path "*/JohnMacFarlane.Pandoc*/pandoc.exe" -print -quit 2>/dev/null)
  if [ -n "$PANDOC" ]; then
    echo "$PANDOC"
    exit 0
  fi
fi

# 3. macOS: Homebrew
if [ -f "/usr/local/bin/pandoc" ]; then
  echo "/usr/local/bin/pandoc"
  exit 0
fi
if [ -f "/opt/homebrew/bin/pandoc" ]; then
  echo "/opt/homebrew/bin/pandoc"
  exit 0
fi

# 4. 常见 Linux 路径
if [ -f "/usr/bin/pandoc" ]; then
  echo "/usr/bin/pandoc"
  exit 0
fi

echo "NOT_FOUND"
