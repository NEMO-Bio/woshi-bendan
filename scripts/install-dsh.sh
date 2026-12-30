#!/usr/bin/env bash
set -euo pipefail

install_skill() (
  skill_root="${DSH_HOME:-$HOME/.dsh}/skills"
  version="2.0.1"
  mkdir -p "$skill_root"
  staging="$(mktemp -d "$skill_root/.woshi-bendan.XXXXXX")"
  target="$skill_root/woshi-bendan"

  cleanup() {
    if [[ -e "$staging/previous" || -L "$staging/previous" ]]; then
      if [[ ! -e "$target" && ! -L "$target" ]]; then
        mv "$staging/previous" "$target" || return
      fi
    fi
    rm -rf -- "$staging"
  }
  trap cleanup EXIT

  curl -fLsS --retry 2 "https://github.com/NEMO-Bio/woshi-bendan/releases/download/v$version/woshi-bendan.zip" -o "$staging/skill.zip"
  unzip -q "$staging/skill.zip" -d "$staging"
  test -f "$staging/woshi-bendan/SKILL.md"
  test -f "$staging/woshi-bendan/references/practice.md"
  grep -Fxq 'disable-model-invocation: true' "$staging/woshi-bendan/SKILL.md"
  grep -Fxq "  version: \"$version\"" "$staging/woshi-bendan/SKILL.md"

  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$staging/previous"
  fi
  mv "$staging/woshi-bendan" "$target"
  printf '已安装《我是笨蛋》v%s 到 %s\n' "$version" "$target"
  printf '在 DeepSeek Harness 新对话中输入 /woshi-bendan 什么是博弈论？\n'
)

install_skill
