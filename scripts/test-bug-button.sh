#!/bin/sh
# The bug button of the publik build: the things that must be in the source.
cd "$(dirname "$0")/.." || exit 1
S=Sources/BetterCastSender
fail=0
ok() { if eval "$1" >/dev/null 2>&1; then echo "ok    $2"; else echo "FAIL  $2"; fail=1; fi; }
ok "grep -q 'appSlug = \"bettercast\"' $S/PublikReport.swift && grep -q '/api/report' $S/PublikReport.swift" "the report module with the slug"
ok "grep -q 'BugButton(bar: true)' $S/BetterCastSenderApp.swift" "the button in the toolbar of the main window"
ok "[ \$(grep -c 'publikBugButton()' $S/BetterCastSenderApp.swift) -ge 2 ]" "the button on the sign-in and welcome views"
ok "grep -q 'PublikReportCommands()' $S/BetterCastSenderApp.swift" "the Help menu"
ok "grep -q 'applicationDockMenu' $S/AppDelegate.swift" "the Dock menu"
ok "! grep -rq 'issues/new' $S" "no report through a GitHub issue with log lines"
V=$(sed -n '/CFBundleShortVersionString/{n;s/.*<string>\(.*\)<\/string>.*/\1/p;}' BetterCastSender-Info.plist)
ok "grep -q 'appVersion = \"$V\"' $S/Publik.swift" "one version: $V"
ok "[ '$V' != 24.0 ]" "the version is new"
ok "grep -q 'publikFeedbackStep(ready:' $S/BetterCastSenderApp.swift" "the step on the main window"
for f in localization/*.lproj/Localizable.strings; do ok "grep -q '^\"Report a Bug\"' $f && grep -q '^\"Found a bug? Have an idea?\"' $f && grep -q '^\"We will respond to you within 24 hours.\"' $f && grep -q '^\"Check the email address.\"' $f" "words in $f"; done
exit $fail
