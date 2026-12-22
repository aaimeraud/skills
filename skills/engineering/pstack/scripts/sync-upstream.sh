#!/usr/bin/env bash
# Three-way comparison of the pstack fork with a newer upstream version.
# Read-only for the fork: every result goes to <out>, never to <ours>.
# Usage: sync-upstream.sh <base> <theirs> <ours> <out>
#   base    upstream package at the commit recorded in UPSTREAM.json
#   theirs  upstream package at the new commit
#   ours    the fork (skills/engineering/pstack)
#   out     an empty or missing directory
# Exit: 0 no manual work, 1 at least one file needs a decision, 2 bad usage.
set -euo pipefail

[ "$#" -eq 4 ] || { echo "usage: sync-upstream.sh <base> <theirs> <ours> <out>" >&2; exit 2; }
base=$1 theirs=$2 ours=$3 out=$4
for dir in "$base" "$theirs" "$ours"; do
	[ -d "$dir/skills" ] || { echo "error: no skills/ in $dir" >&2; exit 2; }
done
if [ -d "$out" ] && [ -n "$(ls -A "$out")" ]; then
	echo "error: $out is not empty" >&2; exit 2
fi
mkdir -p "$out"

# Paths the fork replaces or drops on purpose. Keep in step with UPSTREAM.json.
excluded() {
	case "$1" in
		README.md|plugin.json|.claude-plugin/*|docs/guide/*) return 0 ;;
		skills/setup-pstack/*|skills/make-bot-ui/*|skills/ketchup-video/*|skills/statechart/*) return 0 ;;
		skills/create-formal-verification-skill/*|skills/maintain-formal-verification-skill/*) return 0 ;;
		skills/poteto-mode/scripts/*|skills/poteto-mode/playbooks/worktree-cleanup.md) return 0 ;;
	esac
	return 1
}
put() { mkdir -p "$out/$(dirname "$2")"; cp -p "$1" "$out/$2"; }

todo=0
while IFS= read -r path; do
	excluded "$path" && continue
	b=$base/$path t=$theirs/$path o=$ours/$path
	if [ ! -e "$b" ]; then
		if [ -e "$o" ]; then echo "BOTH-ADDED  $path"; else echo "NEW         $path"; put "$t" "$path"; fi
		todo=1
	elif [ ! -e "$t" ]; then
		echo "DELETED     $path"; todo=1
	elif cmp -s "$b" "$t"; then
		continue
	elif [ ! -e "$o" ]; then
		echo "GONE-HERE   $path"; todo=1
	else
		put "$o" "$path"
		# merge-file returns the number of conflicts, or 255 on error.
		if git merge-file -L fork -L base -L upstream "$out/$path" "$b" "$t"; then
			echo "MERGED      $path"
		else
			code=$?
			[ "$code" -lt 128 ] || { echo "error: merge failed on $path" >&2; exit 2; }
			echo "CONFLICT    $path"; todo=1
		fi
	fi
done < <({ (cd "$base" && find . -type f); (cd "$theirs" && find . -type f); } | sed 's#^\./##' | sort -u)
exit "$todo"
