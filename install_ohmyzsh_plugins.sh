#!/bin/bash
# ========================
# Plugins 설치
# ========================
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
# 1. zsh-autosuggestions
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  echo "📥 zsh-autosuggestions 설치..."
  git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
else
  echo "🔄 zsh-autosuggestions 업데이트..."
  git -C $ZSH_CUSTOM/plugins/zsh-autosuggestions pull
fi

# 2. zsh-syntax-highlighting
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  echo "📥 zsh-syntax-highlighting 설치..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
else
  echo "🔄 zsh-syntax-highlighting 업데이트..."
  git -C $ZSH_CUSTOM/plugins/zsh-syntax-highlighting pull
fi

# 3. zsh-completions
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-completions" ]; then
  echo "📥 zsh-completions 설치..."
  git clone https://github.com/zsh-users/zsh-completions $ZSH_CUSTOM/plugins/zsh-completions
else
  echo "🔄 zsh-completions 업데이트..."
  git -C $ZSH_CUSTOM/plugins/zsh-completions pull
fi

# ========================
# .zshrc 플러그인 적용
# ========================
if grep -q '^plugins=' ~/.zshrc; then
  sed -i.bak 's/^plugins=.*/plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-completions)/' ~/.zshrc
else
  echo 'plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-completions)' >> ~/.zshrc
fi

echo "✅ 설치 완료!"
echo "ℹ️  적용하려면: source ~/.zshrc"