#!/usr/bin/env bash
# Set the identity of a repository generated from this template.
# Run before the first APK is installed whenever possible.
#
#   bash tool/rename_app.sh <package_name> "<Launcher label>" [--org com.example] [--allow-application-id-change]
#
# The initial identity may be selected freely. Once pubspec.yaml is no longer named app_template,
# changing package_name or applicationId prefix is refused unless the explicit opt-in is supplied.
# This script never creates, removes, or rewrites .ops/.
set -euo pipefail

usage='usage: rename_app.sh <package_name> "<Launcher label>" [--org com.example] [--allow-application-id-change]'
new="${1:?${usage}}"
label="${2:?${usage}}"
shift 2
org=""
allow_application_id_change=0
while [ $# -gt 0 ]; do
  case "$1" in
    --org)
      [ $# -ge 2 ] || { echo "--org needs a value"; exit 2; }
      [ -z "$org" ] || { echo "--org may be specified only once"; exit 2; }
      org="$2"; shift 2 ;;
    --allow-application-id-change)
      [ "$allow_application_id_change" = 0 ] || { echo "--allow-application-id-change may be specified only once"; exit 2; }
      allow_application_id_change=1; shift ;;
    *) echo "unknown argument: $1"; exit 2 ;;
  esac
done

# ---- validate everything first; only then mutate ----
[[ "$new" =~ ^[a-z][a-z0-9_]*$ ]] || { echo "package_name must be lowercase snake_case (letters, digits, underscore), got '$new'"; exit 1; }
if [ -n "$org" ]; then
  [[ "$org" =~ ^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$ ]] || { echo "--org must look like com.example"; exit 1; }
fi
label_trim="$(printf '%s' "$label" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
[ -n "$label_trim" ] || { echo "the launcher label must not be empty"; exit 1; }
case "$label" in
  *$'\n'*) echo "the launcher label must be a single line"; exit 1 ;;
  *': '*)  echo "the launcher label must not contain ': ' (it would break the pubspec description)"; exit 1 ;;
esac
[ -f pubspec.yaml ] || { echo "run it from the repository root (pubspec.yaml not found)"; exit 1; }
[ -f .github/workflows/build-apk.yml ] || { echo ".github/workflows/build-apk.yml not found"; exit 1; }
old="$(sed -n 's/^name:[[:space:]]*//p' pubspec.yaml | sed 's/[[:space:]]*#.*$//' | head -n 1 | tr -d "\"' \r")"
[ -n "$old" ] || { echo "no name in pubspec.yaml"; exit 1; }
org_current="$(sed -n 's/.*--org \([A-Za-z0-9_.]*\).*/\1/p' .github/workflows/build-apk.yml | head -n 1)"
org_target="${org:-$org_current}"

if [ "$old" != "app_template" ] && { [ "$old" != "$new" ] || [ "$org_current" != "$org_target" ]; } && [ "$allow_application_id_change" = 0 ]; then
  echo "refusing to change initialized identity (${org_current:-<unknown>}.${old} -> ${org_target:-<unknown>}.${new}); pass --allow-application-id-change only if this is intentional"
  exit 1
fi
if [ -n "$org" ] && [ -z "$org_current" ]; then
  echo "could not find the current --org in .github/workflows/build-apk.yml"
  exit 1
fi

# A marker is an allow-listed manifest, not permission to delete arbitrary .agent files.
if [ "$old" = "app_template" ] && [ -f .agent/.template-memory ]; then
  while IFS= read -r memory_file || [ -n "$memory_file" ]; do
    case "$memory_file" in
      ''|\#*) continue ;;
      BRIEF.md|IMPLEMENTATION_STATE.md|HANDOFF.md|CHANGELOG.md|implementation.md) ;;
      *) echo "unsupported template-memory entry: $memory_file"; exit 1 ;;
    esac
  done < .agent/.template-memory
fi

if [ "$old" != "$new" ]; then
  sed -i "s/^name:[[:space:]]*.*/name: ${new}/" pubspec.yaml
  grep -rl "package:${old}/" lib test 2>/dev/null | while IFS= read -r f; do sed -i "s#package:${old}/#package:${new}/#g" "$f"; done || true
  # Replace app-name references only in the supported project instructions and READMEs.
  for f in AGENTS.md README.md README.ar.md; do
    [ -f "$f" ] && sed -i "s/\\b${old}\\b/${new}/g" "$f"
  done
fi

# pubspec description (escape \\ | & for the sed replacement)
desc_safe="$(printf '%s' "$label_trim" | sed -e 's/[\\|&]/\\&/g')"
sed -i "s|^description:.*|description: ${desc_safe} (built from Flutter-App-Template).|" pubspec.yaml

if [ -f tool/android_label.txt ]; then
  { echo "# The launcher name of the app (first non-comment line). Any language."; printf '%s\n' "$label_trim"; } > tool/android_label.txt
fi

if [ -n "$org" ]; then
  sed -i "s#--org [A-Za-z0-9_.]*#--org ${org}#" .github/workflows/build-apk.yml
fi
org_now="$(sed -n 's/.*--org \([A-Za-z0-9_.]*\).*/\1/p' .github/workflows/build-apk.yml | head -n 1)"

# Remove only the starter memory listed by the marker, once, on the original template name.
if [ "$old" = "app_template" ] && [ -f .agent/.template-memory ]; then
  while IFS= read -r memory_file || [ -n "$memory_file" ]; do
    case "$memory_file" in
      ''|\#*) continue ;;
      BRIEF.md|IMPLEMENTATION_STATE.md|HANDOFF.md|CHANGELOG.md|implementation.md) rm -f ".agent/$memory_file" ;;
    esac
  done < .agent/.template-memory
  rm -f .agent/.template-memory
  echo "template .agent starter memory removed once; HTTP_ONLY.md and other agent files preserved"
fi

echo "renamed: ${old} -> ${new}; launcher label: ${label_trim}"
echo "applicationId: ${org_now:-<org>}.${new}   (avoid changing after the first install; explicit override requires --allow-application-id-change)"
echo "تم ضبط الحزمة ${new} واسم المشغّل ${label_trim}. لم تُعدّل طبقة .ops/."
echo "next: run the pure-Dart tests (or CI), commit on a branch, open a PR, wait for CI."
