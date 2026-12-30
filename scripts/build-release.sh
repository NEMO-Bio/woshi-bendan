#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dist_dir="$repo_root/dist"
mkdir -p "$dist_dir"

base_version="$(sed -n 's/^  version: "\([^"]*\)"$/\1/p' "$repo_root/skills/woshi-bendan/SKILL.md" | head -n 1)"
if [[ -z "$base_version" ]]; then
  echo "错误：无法从 skills/woshi-bendan/SKILL.md 读取 metadata.version" >&2
  exit 1
fi

grep -Fq "version=\"\${WOSHI_BENDAN_VERSION:-$base_version}\"" "$repo_root/scripts/install-dsh.sh" || {
  echo "错误：scripts/install-dsh.sh 默认版本号与 $base_version 不一致" >&2
  exit 1
}

build_one() {
  local skill_name="$1"
  local body_version_pattern="$2"
  local skill_dir="$repo_root/skills/$skill_name"
  local zip_path="$dist_dir/${skill_name}.zip"

  local v
  v="$(sed -n 's/^  version: "\([^"]*\)"$/\1/p' "$skill_dir/SKILL.md" | head -n 1)"
  if [[ "$v" != "$base_version" ]]; then
    echo "错误：skills/$skill_name/SKILL.md 版本号 ($v) 与 $base_version 不一致" >&2
    exit 1
  fi

  grep -Fq "$body_version_pattern" "$skill_dir/SKILL.md" || {
    echo "错误：skills/$skill_name/SKILL.md 正文缺少版本声明 ($body_version_pattern)" >&2
    exit 1
  }
  grep -Fxq 'disable-model-invocation: true' "$skill_dir/SKILL.md" || {
    echo "错误：skills/$skill_name/SKILL.md 缺少 disable-model-invocation: true" >&2
    exit 1
  }
  grep -Fxq '  allow_implicit_invocation: false' "$skill_dir/agents/openai.yaml" || {
    echo "错误：skills/$skill_name/agents/openai.yaml 缺少 allow_implicit_invocation: false" >&2
    exit 1
  }

  for ref in drill.md evidence.md; do
    test -f "$skill_dir/references/$ref" || {
      echo "错误：skills/$skill_name 缺少 references/$ref" >&2
      exit 1
    }
  done

  rm -f "$zip_path"
  (
    cd "$repo_root/skills"
    if command -v zip >/dev/null 2>&1; then
      zip -rq "$zip_path" "$skill_name"
    else
      python3 -c '
import os, sys, zipfile
zip_path, base = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as zf:
    for root, _, files in os.walk(base):
        for fn in sorted(files):
            full = os.path.join(root, fn)
            zf.write(full, os.path.relpath(full, os.path.dirname(base)))
' "$zip_path" "$skill_dir"
    fi
  )

  printf '校验通过，已打包 %s v%s -> %s\n' "$skill_name" "$base_version" "$zip_path"
}

build_one "woshi-bendan" "版本 $base_version。"
build_one "ask-dumb" "Version $base_version."
