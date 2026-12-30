#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_dir="$repo_root/skills/woshi-bendan"
dist_dir="$repo_root/dist"
zip_path="$dist_dir/woshi-bendan.zip"

version="$(sed -n 's/^  version: "\([^"]*\)"$/\1/p' "$skill_dir/SKILL.md" | head -n 1)"
if [[ -z "$version" ]]; then
  echo "错误：无法从 skills/woshi-bendan/SKILL.md 读取 metadata.version" >&2
  exit 1
fi

grep -Fq "版本 $version。" "$skill_dir/SKILL.md" || {
  echo "错误：SKILL.md 正文版本号与 metadata.version ($version) 不一致" >&2
  exit 1
}
grep -Fq "version=\"\${WOSHI_BENDAN_VERSION:-$version}\"" "$repo_root/scripts/install-dsh.sh" || {
  echo "错误：scripts/install-dsh.sh 默认版本号与 $version 不一致" >&2
  exit 1
}
grep -Fxq 'disable-model-invocation: true' "$skill_dir/SKILL.md" || {
  echo "错误：SKILL.md 缺少 disable-model-invocation: true" >&2
  exit 1
}
grep -Fxq '  allow_implicit_invocation: false' "$skill_dir/agents/openai.yaml" || {
  echo "错误：agents/openai.yaml 缺少 allow_implicit_invocation: false" >&2
  exit 1
}

for ref in drill.md evidence.md; do
  test -f "$skill_dir/references/$ref" || {
    echo "错误：缺少 references/$ref" >&2
    exit 1
  }
done

mkdir -p "$dist_dir"
rm -f "$zip_path"

(
  cd "$repo_root/skills"
  if command -v zip >/dev/null 2>&1; then
    zip -rq "$zip_path" woshi-bendan
  else
    python3 -c '
import os, sys, zipfile
zip_path, base = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as zf:
    for root, _, files in os.walk(base):
        for fn in sorted(files):
            full = os.path.join(root, fn)
            zf.write(full, os.path.relpath(full, os.path.dirname(base)))
' "$zip_path" "$repo_root/skills/woshi-bendan"
  fi
)

printf '校验通过，已打包 v%s -> %s\n' "$version" "$zip_path"
