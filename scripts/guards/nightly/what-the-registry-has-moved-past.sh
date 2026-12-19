#!/usr/bin/env bash
# What the registry has moved past since this project last looked
#
# WHY THIS EXISTS
# The commit-path check only fires on a dependency being ADDED, by the operator's call on
# 2026-09-17: habits for new work, reporting for what is already here. This is the reporting
# half. It never refuses anything, so a project built before the convention existed is visible
# without being blocked.
#
# IT IS NIGHTLY BECAUSE IT IS SLOW. Thirteen packages queried in parallel took 52 seconds on
# the operator's machine, all of it network wait. That cannot sit on a commit path with a
# two-second budget.
#
# READ IT WITH SUSPICION IN TWO PLACES, both measured 2026-09-17:
#   a registry "latest" tag can be an unfinished release candidate — prisma's was 8.0.0-rc.15
#   a registry "latest" tag can be OLDER than what you run — @types/node's was, by two majors
# The report prints the tag beside the highest stable release wherever they disagree, and
# neither is automatically the right answer.

set -uo pipefail
NAME="what-the-registry-has-moved-past"
CHECK="$HOME/.claude/dep-freshness.mjs"

# IT RUNS IN ITS OWN REPOSITORY, WHEREVER IT WAS STARTED. The shared checker reads package.json from
# the folder it starts in, and the night run starts every check in an empty folder. Until 2026-12-19
# this read that empty folder in all 24 repositories and printed ok in about 300 ms, having read nothing.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$ROOT" || { printf "FAIL %s - could not enter its repository at %s\n" "$NAME" "$ROOT"; exit 1; }

if [ ! -f "$CHECK" ]; then
  printf "FAIL %s - the shared checker is missing from %s\n" "$NAME" "$CHECK"
  exit 1
fi

# THE CONTROL, same as the fast tier's: a comparison that cannot say "behind" would report
# every project clean forever, which is the most comfortable way for this to be useless.
canary_out="$(node "$CHECK" --selftest 2>&1)" || canary_out="CANARY FAILED: the control itself exited $? - $canary_out"
case "$canary_out" in
  ""|*"CANARY FAILED"*)
    printf "FAIL %s - the check is BLIND. Its own control said: %s\n" \
      "$NAME" "${canary_out:-nothing at all}"
    exit 1 ;;
esac

# OK ONLY WHEN THE LOOKUP ANSWERED. Until 2026-12-18 this printed ok after any exit, so a lookup that
# crashed in 24 repositories read exactly like one that found everything current. Packages behind
# still pass, by the 2026-09-17 call; a crash, silence or an unanswered package does not.
out="$(node "$CHECK" --sweep 2>&1)"; rc=$?
[ -n "$out" ] && printf '%s\n' "$out"
if [ "$rc" -ne 0 ]; then
  printf "FAIL %s - the lookup exited %s, so nothing above was checked\n" "$NAME" "$rc"
  exit 1
fi
if [ -f package.json ] && [ -z "$out" ]; then
  printf "FAIL %s - the lookup gave no answer for this project's package.json\n" "$NAME"
  exit 1
fi
case "$out" in *"NOT CHECKED"*)
  printf "FAIL %s - the registry gave no answer for a package marked NOT CHECKED above\n" "$NAME"
  exit 1 ;;
esac
printf "ok   %s\n" "$NAME"
