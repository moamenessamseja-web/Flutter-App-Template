#!/usr/bin/env bash
# Self-test for tool/ci_android.sh and tool/rename_app.sh on mock fixtures — no Flutter, no network.
# Runs in seconds: locally, in Termux, and in the "Script check" CI job on every PR.
# It proves the injections stay idempotent, identity setup preserves Ops, and template memory is removed only once.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/ci_selftest.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT
PASS=0
ok()   { PASS=$((PASS+1)); echo "PASS: $1"; }
must() { local d="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$d"; else echo "FAIL: $d"; exit 1; fi; }
must_fail() { local d="$1"; shift; if "$@" >/dev/null 2>&1; then echo "FAIL: $d (unexpected success)"; exit 1; else ok "$d"; fi; }

# ---------- ci_android.sh ----------
A="$WORK/android-case"; mkdir -p "$A/android/app/src/main" "$A/tool"
cp "$HERE/ci_android.sh" "$A/tool/"
cat > "$A/android/app/src/main/AndroidManifest.xml" <<'XML'
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:label="app_template"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        <activity android:name=".MainActivity" android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
    </application>
</manifest>
XML
printf '// mock gradle file\n' > "$A/android/app/build.gradle.kts"
printf '%s\n' 'تطبيق الاختبار' > "$A/tool/android_label.txt"
printf '%s\n' 'notifications' > "$A/tool/android_features.txt"
M="$A/android/app/src/main/AndroidManifest.xml"; G="$A/android/app/build.gradle.kts"
(cd "$A" && bash tool/ci_android.sh)
must "label injected"            grep -qF 'android:label="تطبيق الاختبار"' "$M"
must "POST_NOTIFICATIONS added"  grep -q 'POST_NOTIFICATIONS' "$M"
must "boot receiver added"       grep -q 'ScheduledNotificationBootReceiver' "$M"
must "desugaring added"          grep -q 'desugar_jdk_libs' "$G"
must "proguard written"          test -f "$A/android/app/proguard-rules.pro"
must "TypeToken keep present"    grep -q 'com.google.gson.reflect.TypeToken' "$A/android/app/proguard-rules.pro"
must "broad Gson keep removed"   bash -c '! grep -q "keep class com.google.gson.\*\*" "$1"' _ "$A/android/app/proguard-rules.pro"
(cd "$A" && bash tool/ci_android.sh)
[ "$(grep -c 'POST_NOTIFICATIONS' "$M")" = "1" ] || { echo "FAIL: permission duplicated"; exit 1; }
[ "$(grep -c 'android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver"' "$M")" = "1" ] || { echo "FAIL: receiver duplicated"; exit 1; }
[ "$(grep -c 'desugar_jdk_libs' "$G")" = "1" ] || { echo "FAIL: desugaring duplicated"; exit 1; }
ok "second run is idempotent"
printf '%s\n' 'تطبيق "اختبار" & <أ>' > "$A/tool/android_label.txt"
(cd "$A" && bash tool/ci_android.sh)
must "hostile label escaped"     grep -qF 'android:label="تطبيق &quot;اختبار&quot; &amp; &lt;أ&gt;"' "$M"
printf '%s\n' 'bogus' > "$A/tool/android_features.txt"
must_fail "unknown feature fails loudly" bash -c 'cd "$1" && bash tool/ci_android.sh' _ "$A"
printf '%s\n' 'notifications' > "$A/tool/android_features.txt"
E="$WORK/empty"; mkdir -p "$E/tool"; cp "$HERE/ci_android.sh" "$E/tool/"
must_fail "missing manifest fails loudly" bash -c 'cd "$1" && bash tool/ci_android.sh' _ "$E"

# ---------- rename_app.sh ----------
R="$WORK/rename-case"; mkdir -p "$R/lib" "$R/test" "$R/docs" "$R/tool" "$R/.github/workflows" "$R/.agent" "$R/.ops/tasks"
cp "$HERE/rename_app.sh" "$R/tool/"
cat > "$R/pubspec.yaml" <<'PS'
name: app_template
description: Flutter app (generated from Flutter-App-Template).
publish_to: none
version: 1.0.0+1
PS
printf "import 'package:app_template/app.dart';\n" > "$R/lib/main.dart"
printf "import 'package:app_template/data/storage.dart';\n" > "$R/test/a_test.dart"
for f in AGENTS.md README.md README.ar.md; do printf 'app_template app_template\n' > "$R/$f"; done
printf '%s\n' '# comment' 'App Template' > "$R/tool/android_label.txt"
printf 'jobs:\n  android:\n    with:\n      scaffold_args: "--org com.moamen"\n' > "$R/.github/workflows/build-apk.yml"
printf 'app-template ops state must remain untouched\n' > "$R/.ops/PLAN.md"
printf 'historical card T-02\n' > "$R/.ops/tasks/T-02.md"
printf 'ledger sentinel\n' > "$R/.ops/LEDGER.md"
printf 'gateway profile\n' > "$R/.agent/HTTP_ONLY.md"
printf 'gateway index\n' > "$R/.agent/README.md"
printf 'owner-provided file\n' > "$R/.agent/ACCESS.md"
for f in BRIEF.md IMPLEMENTATION_STATE.md HANDOFF.md CHANGELOG.md implementation.md; do printf 'template memory: %s\n' "$f" > "$R/.agent/$f"; done
cat > "$R/.agent/.template-memory" <<'MEM'
# Template-owned memory paths; rename_app.sh removes only these when initializing app_template.
BRIEF.md
IMPLEMENTATION_STATE.md
HANDOFF.md
CHANGELOG.md
implementation.md
MEM
starter_before="$(find "$R" -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum)"
must_fail "empty label rejected" bash -c 'cd "$1" && bash tool/rename_app.sh other_app "   "' _ "$R"
must_fail "bad package rejected" bash -c 'cd "$1" && bash tool/rename_app.sh Bad-Name "x"' _ "$R"
must_fail "bad org rejected" bash -c 'cd "$1" && bash tool/rename_app.sh other_app "x" --org NOT-ORG' _ "$R"
starter_after="$(find "$R" -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum)"
[ "$starter_before" = "$starter_after" ] || { echo "FAIL: invalid input modified the fixture"; exit 1; }
ok "invalid inputs make no mutations"
ops_before="$(find "$R/.ops" -type f -print0 | sort -z | xargs -0 sha256sum)"
(cd "$R" && bash tool/rename_app.sh my_app "عدّادي" --org com.example)
must "pubspec name set"          grep -q '^name: my_app' "$R/pubspec.yaml"
must "pubspec description set"   grep -q 'عدّادي' "$R/pubspec.yaml"
must "lib imports rewritten"     grep -q 'package:my_app/' "$R/lib/main.dart"
must "test imports rewritten"    grep -q 'package:my_app/' "$R/test/a_test.dart"
must_fail "no old imports left"  grep -rq 'package:app_template/' "$R/lib" "$R/test"
must "docs renamed (en)"         grep -q 'my_app' "$R/README.md"
must "docs renamed (ar)"         grep -q 'my_app' "$R/README.ar.md"
must "launcher label set"        bash -c '[ "$(sed -n 2p "$1")" = "عدّادي" ]' _ "$R/tool/android_label.txt"
must "org set in workflow"       grep -q -- '--org com.example' "$R/.github/workflows/build-apk.yml"
must "ops files left unchanged"  bash -c '[ "$(find "$1/.ops" -type f -print0 | sort -z | xargs -0 sha256sum)" = "$2" ]' _ "$R" "$ops_before"
must "HTTP-only profile preserved" grep -q 'gateway profile' "$R/.agent/HTTP_ONLY.md"
must "gateway index preserved"   grep -q 'gateway index' "$R/.agent/README.md"
must "other agent file preserved" grep -q 'owner-provided' "$R/.agent/ACCESS.md"
must_fail "template brief removed once" test -e "$R/.agent/BRIEF.md"
must_fail "template state removed once" test -e "$R/.agent/IMPLEMENTATION_STATE.md"
must_fail "template handoff removed once" test -e "$R/.agent/HANDOFF.md"
must_fail "template changelog removed once" test -e "$R/.agent/CHANGELOG.md"
must_fail "template inventory removed once" test -e "$R/.agent/implementation.md"
must_fail "template memory marker removed" test -e "$R/.agent/.template-memory"
printf 'later agent-owned handoff\n' > "$R/.agent/HANDOFF.md"
(cd "$R" && bash tool/rename_app.sh my_app "عدّادي" --org com.example)
must "later agent memory survives rerun" grep -q 'later agent-owned' "$R/.agent/HANDOFF.md"

# An already initialized identity cannot be changed unless the owner opts in.
identity_before="$(find "$R" -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum)"
must_fail "identity change rejected by default" bash -c 'cd "$1" && bash tool/rename_app.sh other_app "اسم جديد" --org com.example' _ "$R"
identity_after="$(find "$R" -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum)"
[ "$identity_before" = "$identity_after" ] || { echo "FAIL: rejected identity change modified files"; exit 1; }
ok "rejected identity change made no mutations"
must_fail "applicationId prefix change rejected by default" bash -c 'cd "$1" && bash tool/rename_app.sh my_app "عدّادي" --org org.example' _ "$R"
(cd "$R" && bash tool/rename_app.sh other_app "اسم جديد" --org com.example --allow-application-id-change)
must "explicit applicationId change accepted" grep -q '^name: other_app' "$R/pubspec.yaml"
must "explicit identity change updates imports" grep -q 'package:other_app/' "$R/lib/main.dart"
(cd "$R" && bash tool/rename_app.sh other_app "اسم جديد" --org org.example --allow-application-id-change)
must "explicit org change accepted" grep -q -- '--org org.example' "$R/.github/workflows/build-apk.yml"

N="$WORK/no-ops-case"; mkdir -p "$N/lib" "$N/test" "$N/tool" "$N/.github/workflows"
cp "$HERE/rename_app.sh" "$N/tool/"
printf 'name: app_template\ndescription: template\n' > "$N/pubspec.yaml"
printf 'jobs:\n  android:\n    with:\n      scaffold_args: "--org com.moamen"\n' > "$N/.github/workflows/build-apk.yml"
printf '%s\n' '# comment' 'App Template' > "$N/tool/android_label.txt"
(cd "$N" && bash tool/rename_app.sh clean_app "تطبيق نظيف")
must_fail "rename does not create ops" test -e "$N/.ops"

echo "tool self-test: $PASS passed, 0 failed"
