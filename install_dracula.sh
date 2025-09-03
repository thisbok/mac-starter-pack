#!/bin/bash

# oh-my-zsh 커스텀 테마 경로 확인
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
THEME_DIR="$ZSH_CUSTOM/themes/dracula"

echo "🔄 Dracula ZSH Theme 재설치 시작..."

# 기존 테마 제거
if [ -d "$THEME_DIR" ]; then
  echo "🗑️ 기존 Dracula 테마 제거..."
  rm -rf "$THEME_DIR"
fi

# 새로 설치
echo "📥 Dracula 테마 클론..."
git clone https://github.com/dracula/zsh.git "$THEME_DIR"

# symlink 생성 (dracula.zsh-theme → custom/themes)
if [ ! -f "$ZSH_CUSTOM/themes/dracula.zsh-theme" ]; then
  ln -s "$THEME_DIR/dracula.zsh-theme" "$ZSH_CUSTOM/themes/dracula.zsh-theme"
fi

# .zshrc 테마 설정 확인 및 수정
if grep -q 'ZSH_THEME=' ~/.zshrc; then
  sed -i.bak 's/^ZSH_THEME=.*/ZSH_THEME="dracula"/' ~/.zshrc
else
  echo 'ZSH_THEME="dracula"' >> ~/.zshrc
fi

echo "✅ Dracula ZSH Theme 재설치 완료!"
echo "ℹ️  적용하려면: source ~/.zshrc"
