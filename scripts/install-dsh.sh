#!/usr/bin/env bash
set -euo pipefail

install_skill() (
  skill_root="${DSH_HOME:-$HOME/.dsh}/skills"
  version="${WOSHI_BENDAN_VERSION:-2.1.0}"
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

  if ! command -v curl >/dev/null 2>&1; then
    printf '错误：未找到 curl，请先安装 curl 或手动下载 Release ZIP 解压到 %s\n' "$target" >&2
    exit 1
  fi

  extract_zip() {
    local zip_path="$1"
    local dest_dir="$2"
    if command -v unzip >/dev/null 2>&1; then
      unzip -q "$zip_path" -d "$dest_dir"
    elif command -v python3 >/dev/null 2>&1; then
      python3 -m zipfile -e "$zip_path" "$dest_dir"
    else
      printf '错误：需要 unzip 或 python3 才能解压安装包。\n' >&2
      exit 1
    fi
  }

  curl -fLsS --connect-timeout 15 --max-time 60 --retry 2 \
    "https://github.com/NEMO-Bio/woshi-bendan/releases/download/v$version/woshi-bendan.zip" \
    -o "$staging/skill.zip"
  extract_zip "$staging/skill.zip" "$staging"

  test -f "$staging/woshi-bendan/SKILL.md"
  test -f "$staging/woshi-bendan/references/drill.md"
  test -f "$staging/woshi-bendan/references/evidence.md"
  grep -Fxq 'disable-model-invocation: true' "$staging/woshi-bendan/SKILL.md"
  grep -Fxq "  version: \"$version\"" "$staging/woshi-bendan/SKILL.md"

  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$staging/previous"
  fi
  mv "$staging/woshi-bendan" "$target"
  printf '已安装《我是笨蛋》v%s 到 %s\n' "$version" "$target"
  printf '在 DeepSeek Harness 新对话中输入 /woshi-bendan 什么是热传导方程？\n'
)

install_skill
