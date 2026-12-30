#!/usr/bin/env bash
set -euo pipefail

install_skill() (
  skill_root="${DSH_HOME:-$HOME/.dsh}/skills"
  version="${WOSHI_BENDAN_VERSION:-2.1.0}"
  skill_name="${SKILL_NAME:-woshi-bendan}"

  for arg in "$@"; do
    case "$arg" in
      --en|--ask-dumb)
        skill_name="ask-dumb"
        ;;
      --zh|--woshi-bendan)
        skill_name="woshi-bendan"
        ;;
    esac
  done

  if [[ "$skill_name" != "woshi-bendan" && "$skill_name" != "ask-dumb" ]]; then
    printf '错误：不支持的技能名 %s（可选：woshi-bendan 或 ask-dumb）\n' "$skill_name" >&2
    exit 1
  fi

  mkdir -p "$skill_root"
  staging="$(mktemp -d "$skill_root/.${skill_name}.XXXXXX")"
  target="$skill_root/$skill_name"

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
    printf 'Error: curl is required. Alternatively, download %s.zip manually and extract it to %s\n' "$skill_name" "$target" >&2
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
      printf 'Error: unzip or python3 is required to extract the archive.\n' >&2
      exit 1
    fi
  }

  curl -fLsS --connect-timeout 15 --max-time 60 --retry 2 \
    "https://github.com/NEMO-Bio/woshi-bendan/releases/download/v$version/${skill_name}.zip" \
    -o "$staging/skill.zip"
  extract_zip "$staging/skill.zip" "$staging"

  test -f "$staging/$skill_name/SKILL.md"
  test -f "$staging/$skill_name/references/drill.md"
  test -f "$staging/$skill_name/references/evidence.md"
  grep -Fxq 'disable-model-invocation: true' "$staging/$skill_name/SKILL.md"
  grep -Fxq "  version: \"$version\"" "$staging/$skill_name/SKILL.md"

  if [[ -e "$target" || -L "$target" ]]; then
    mv "$target" "$staging/previous"
  fi
  mv "$staging/$skill_name" "$target"

  if [[ "$skill_name" == "ask-dumb" ]]; then
    printf 'Installed AskDumb (ask-dumb) v%s to %s\n' "$version" "$target"
    printf 'Open a new DeepSeek Harness chat and try: /ask-dumb What is self-attention in a Transformer?\n'
  else
    printf '已安装《我是笨蛋》v%s 到 %s\n' "$version" "$target"
    printf '在 DeepSeek Harness 新对话中输入 /woshi-bendan 什么是热传导方程？\n'
  fi
)

install_skill "$@"
