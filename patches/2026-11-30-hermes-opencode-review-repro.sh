#!/usr/bin/env bash
# Reproduction for NousResearch/hermes-agent#160815.
# Builds a throwaway local "upstream" with a PR ref (refs/pull/42/head) and a
# main branch that has moved on since the PR branched. Then runs the opencode
# skill's "review in a temporary clone" command before and after the patch, with
# a stub `opencode` that just prints which files it was given via -f.
#
# Usage: run from the root of a hermes-agent checkout that has the patch applied:
#   bash /path/to/2026-11-30-hermes-opencode-review-repro.sh
# Synthetic data only. Needs git and bash, nothing else.
set -euo pipefail
WORK=$(mktemp -d)
mkdir -p "$WORK/bin"
cat > "$WORK/bin/opencode" <<'STUB'
#!/usr/bin/env bash
shift 3   # drop "run", the prompt and "-f"; what is left is the file list
echo "checked out: $(git rev-parse --abbrev-ref HEAD)   -f files: [$*]"
STUB
chmod +x "$WORK/bin/opencode"

git init -q -b main "$WORK/up"
(
  cd "$WORK/up"
  git config user.email repro@example.invalid; git config user.name repro
  echo a > app.py; git add .; git commit -qm init
  git checkout -qb pr; echo b >> app.py; echo f > feature.py; git add .; git commit -qm "the PR"
  git update-ref refs/pull/42/head pr
  git checkout -q main; echo m > main_only.py; git add .; git commit -qm "main moves on"
  git branch -qD pr
)
UP="file://$WORK/up"
extract() { grep -o 'terminal(command="REVIEW=.*", pty=true)' | sed -E 's/^terminal\(command="//; s/", pty=true\)$//' | sed "s#https://github.com/user/repo.git#$UP#"; }

SKILL=optional-skills/autonomous-ai-agents/opencode/SKILL.md
OLD=$(git show HEAD:"$SKILL" | extract)
NEW=$(extract < "$SKILL")
export PATH="$WORK/bin:$PATH"

echo "Before (HEAD):"; bash -c "$OLD" 2>/dev/null | tail -1
echo "After (working tree):"; bash -c "$NEW" 2>/dev/null | tail -1
echo "Expected after: the PR's files only (app.py feature.py), not main_only.py"
rm -rf "$WORK"
