#!/usr/bin/env bash
# 改版本号：scripts/release.sh <插件名> <新版本>   例：scripts/release.sh ios-native-design 0.3.0
# 只检查：scripts/release.sh --check            （CI 用，plugin.json 与 SKILL.md 版本不一致或 CHANGELOG 缺条目就失败）
# 约定：插件 plugins/<名>/ 里的技能目录也叫 <名>；CHANGELOG 按「## <名>」分节，条目写「### <版本> — 日期」
# 变量后面紧跟中文标点时必须写成 ${var}，否则 bash 会把中文当成变量名的一部分
set -euo pipefail
cd "$(dirname "$0")/.."

skill_file() { echo "plugins/${1}/skills/${1}/SKILL.md"; }
plugin_json() { echo "plugins/${1}/.claude-plugin/plugin.json"; }
# 只读 frontmatter 里的 version
skill_version() { awk '/^---$/{n++; next} n==1 && /^  version:/{print $2; exit}' "$(skill_file "${1}")"; }
# 只在 CHANGELOG 的「## <名>」分节里找「### <版本> 」
changelog_has() {
  awk -v sec="## ${1}" -v head="### ${2} " '
    $0 == sec { inside = 1; next }
    /^## / { inside = 0 }
    inside && index($0, head) == 1 { found = 1 }
    END { exit found ? 0 : 1 }
  ' CHANGELOG.md
}

check() {
  local failed=0
  for dir in plugins/*/; do
    local name pv sv
    name=$(basename "${dir}")
    if [ ! -f "$(skill_file "${name}")" ]; then
      echo "✗ ${name}：找不到 $(skill_file "${name}")，技能目录要和插件同名" >&2
      failed=1
      continue
    fi
    pv=$(jq -r '.version // empty' "$(plugin_json "${name}")")
    sv=$(skill_version "${name}")
    if [ -z "${pv}" ] || [ "${pv}" != "${sv}" ]; then
      echo "✗ ${name}：plugin.json=${pv}，SKILL.md=${sv}，两处必须一致" >&2
      failed=1
      continue
    fi
    if ! changelog_has "${name}" "${pv}"; then
      echo "✗ ${name}：CHANGELOG.md 的「## ${name}」分节里没有 ${pv} 的条目" >&2
      failed=1
      continue
    fi
    echo "✓ ${name} ${pv}"
  done
  return "${failed}"
}

if [ "${1:-}" = "--check" ]; then
  check
  exit $?
fi

name=${1:?用法：scripts/release.sh <插件名> <新版本> 或 --check}
version=${2:?缺少新版本号}
[[ "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "版本号要写成 X.Y.Z" >&2; exit 1; }
[ -f "$(plugin_json "${name}")" ] || { echo "找不到插件 ${name}" >&2; exit 1; }

tmp=$(mktemp)
jq --arg v "${version}" '.version = $v' "$(plugin_json "${name}")" > "${tmp}" && mv "${tmp}" "$(plugin_json "${name}")"
# 只改 frontmatter 里的 version，正文里同样写法的行不动
tmp=$(mktemp)
awk -v v="${version}" '/^---$/{n++} n==1 && /^  version:/{print "  version: " v; next} {print}' "$(skill_file "${name}")" > "${tmp}" \
  && mv "${tmp}" "$(skill_file "${name}")"

echo "已改成 ${version}。下一步：在 CHANGELOG.md 的「## ${name}」下加「### ${version} — 日期」条目，合并后打 tag：git tag ${name}-v${version}"
# 刚改完版本时 CHANGELOG 还没写，这里只提醒、不报错
check || true
