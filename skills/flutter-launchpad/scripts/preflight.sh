#!/usr/bin/env bash
# Flutter Launchpad preflight: read-only store-readiness check for a Flutter project.
# Usage: run from the Flutter project root, or pass its path:  preflight.sh [path]
set -u

ROOT="${1:-.}"
cd "$ROOT" || { echo "Directory not found: $ROOT"; exit 1; }

if [ -t 1 ]; then G=$'\033[32m'; Y=$'\033[33m'; R=$'\033[31m'; N=$'\033[0m'; else G=; Y=; R=; N=; fi
ok()   { printf '  %sOK%s       %s\n' "$G" "$N" "$1"; }
warn() { printf '  %sWARN%s     %s\n' "$Y" "$N" "$1"; }
miss() { printf '  %sMISSING%s  %s\n' "$R" "$N" "$1"; }
info() { printf '  INFO     %s\n' "$1"; }

if [ ! -f pubspec.yaml ]; then
  echo "pubspec.yaml not found: run this from the root of a Flutter project."
  exit 1
fi

IN_GIT=0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 && IN_GIT=1

echo "== General"
VERSION_LINE=$(grep -E '^version:' pubspec.yaml | head -1)
if [ -n "$VERSION_LINE" ]; then
  if echo "$VERSION_LINE" | grep -q '+'; then ok "pubspec $VERSION_LINE"
  else warn "pubspec '$VERSION_LINE' has no '+N' build number. Use e.g. version: 1.0.0+1"; fi
else
  miss "'version:' line in pubspec.yaml"
fi
if command -v flutter >/dev/null 2>&1; then
  info "$(flutter --version 2>/dev/null | head -1)"
else
  warn "flutter command not found on PATH"
fi

echo "== Android"
GRADLE=""
for f in android/app/build.gradle.kts android/app/build.gradle; do
  [ -f "$f" ] && GRADLE="$f" && break
done
if [ -z "$GRADLE" ]; then
  warn "android/app/build.gradle(.kts) not found (no Android target?)"
else
  APPID=$(grep -E 'applicationId' "$GRADLE" | head -1 | sed -E 's/.*applicationId[ =]*//; s/["'\'' ]//g')
  if [ -z "$APPID" ]; then miss "applicationId in $GRADLE"
  elif echo "$APPID" | grep -q '^com\.example'; then warn "applicationId is still the default: $APPID (permanent once published)"
  else ok "applicationId $APPID"; fi

  TSDK=$(grep -E 'targetSdk' "$GRADLE" | head -1 | sed -E 's/^[[:space:]]*//')
  if [ -n "$TSDK" ]; then info "$TSDK (check Play's current minimum)"; else warn "targetSdk not found in $GRADLE"; fi

  if grep -q 'signingConfigs' "$GRADLE" && grep -q 'key.properties' "$GRADLE"; then
    ok "release signingConfig reads key.properties"
  elif grep -Eq 'signingConfig *= *signingConfigs.getByName\("debug"\)|signingConfig signingConfigs.debug' "$GRADLE"; then
    miss "release build is still signed with the debug key (Play rejects it)"
  else
    warn "no release signingConfig using key.properties found"
  fi
fi

if [ -f android/key.properties ]; then
  ok "android/key.properties exists"
  if [ $IN_GIT -eq 1 ]; then
    if git check-ignore -q android/key.properties; then ok "key.properties is git-ignored"
    else miss "key.properties is NOT git-ignored"; fi
  fi
else
  warn "android/key.properties not found (needed to sign the release build)"
fi

if [ $IN_GIT -eq 1 ]; then
  TRACKED=$(git ls-files | grep -Ei '\.(jks|keystore|p12|p8)$|key\.properties$' || true)
  if [ -n "$TRACKED" ]; then miss "key files tracked by git: $(echo $TRACKED)"
  else ok "no keystores or keys tracked by git"; fi
fi

MANIFEST=android/app/src/main/AndroidManifest.xml
if [ -f "$MANIFEST" ]; then
  if grep -q 'android.permission.INTERNET' "$MANIFEST"; then ok "INTERNET permission in the main manifest"
  else warn "no INTERNET permission in the main manifest (if the app uses the network, the release build breaks)"; fi
  SENS=$(grep -oE 'android\.permission\.(ACCESS_BACKGROUND_LOCATION|READ_SMS|SEND_SMS|READ_CALL_LOG|READ_CONTACTS|MANAGE_EXTERNAL_STORAGE|QUERY_ALL_PACKAGES|REQUEST_INSTALL_PACKAGES)' "$MANIFEST" | sort -u)
  [ -n "$SENS" ] && warn "sensitive permissions (need a Play declaration): $(echo $SENS)"
  LABEL=$(grep -oE 'android:label="[^"]*"' "$MANIFEST" | head -1)
  [ -n "$LABEL" ] && info "Android app name: $LABEL"
fi

echo "== iOS"
PBX=ios/Runner.xcodeproj/project.pbxproj
if [ ! -f "$PBX" ]; then
  warn "ios/Runner.xcodeproj not found (no iOS target?)"
else
  BID=$(grep -E 'PRODUCT_BUNDLE_IDENTIFIER' "$PBX" | grep -v RunnerTests | head -1 | sed -E 's/.*= *//; s/[;" ]//g')
  if [ -z "$BID" ]; then miss "PRODUCT_BUNDLE_IDENTIFIER"
  elif echo "$BID" | grep -q '^com\.example'; then warn "Bundle ID is still the default: $BID"
  else ok "Bundle ID $BID"; fi
  if grep -q 'DEVELOPMENT_TEAM' "$PBX"; then ok "DEVELOPMENT_TEAM is set"
  else warn "DEVELOPMENT_TEAM not set (pick a Team under Signing & Capabilities)"; fi
fi

PLIST=ios/Runner/Info.plist
if [ -f "$PLIST" ]; then
  if grep -q 'ITSAppUsesNonExemptEncryption' "$PLIST"; then ok "ITSAppUsesNonExemptEncryption declared"
  else warn "ITSAppUsesNonExemptEncryption missing (App Store Connect will ask on every build)"; fi
  USAGES=$(grep -oE 'NS[A-Za-z]+UsageDescription' "$PLIST" | sort -u)
  if [ -n "$USAGES" ]; then info "permission strings: $(echo $USAGES)"
  else info "no NS…UsageDescription keys (fine only if neither the app nor its plugins request permissions)"; fi
fi
if [ -d ios ]; then
  if find ios -name 'PrivacyInfo.xcprivacy' -not -path '*/Pods/*' | grep -q .; then ok "PrivacyInfo.xcprivacy present"
  else warn "app PrivacyInfo.xcprivacy missing (required if the app uses required-reason APIs)"; fi
  if command -v xcodebuild >/dev/null 2>&1; then
    XV=$(xcodebuild -version 2>/dev/null | head -1)
    info "$XV (uploads require Xcode 26+ since April 28, 2026)"
  fi
fi

echo
echo "Preflight finished. Nothing was changed."
