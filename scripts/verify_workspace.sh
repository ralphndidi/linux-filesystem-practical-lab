#!/usr/bin/env bash
# verify_workspace.sh - checks a finished linux_practical workspace.
# Usage: bash scripts/verify_workspace.sh [path-to-linux_practical]
# Default path: $HOME/linux_practical
set -u

ROOT="${1:-$HOME/linux_practical}"
PASS=0
FAIL=0

ok()  { echo "[PASS] $1"; PASS=$((PASS + 1)); }
bad() { echo "[FAIL] $1"; FAIL=$((FAIL + 1)); }

check_dir() {
  if [ -d "$ROOT/$1" ]; then ok "Directory exists: $1"; else bad "Missing directory: $1"; fi
}

check_empty_file() {
  if [ -f "$ROOT/$1" ] && [ ! -s "$ROOT/$1" ]; then
    ok "Empty file (0 bytes): $1"
  else
    bad "Expected an existing empty file: $1"
  fi
}

check_mode() {
  local path="$1" expected="$2" actual
  actual=$(stat -c '%a' "$ROOT/$path" 2>/dev/null || echo "none")
  if [ "$actual" = "$expected" ]; then
    ok "Permissions $expected on $path"
  else
    bad "Permissions on $path are $actual (expected $expected)"
  fi
}

echo "Checking workspace: $ROOT"
echo "-----------------------------------------"

if [ ! -d "$ROOT" ]; then
  bad "Workspace directory not found: $ROOT"
  echo "Passed: $PASS  Failed: $FAIL"
  exit 1
fi

# Task B - directories
check_dir "documents"
check_dir "reports"
check_dir "backup"
check_dir "documents/drafts"

# Task C - student_info.txt with at least 4 lines
if [ -f "$ROOT/documents/student_info.txt" ]; then
  lines=$(wc -l < "$ROOT/documents/student_info.txt")
  if [ "$lines" -ge 4 ]; then ok "student_info.txt has $lines lines (4+ required)"; else bad "student_info.txt has only $lines lines (4+ required)"; fi
else
  bad "Missing file: documents/student_info.txt"
fi

# Task C - empty files (summary.txt is filled in during Task F, so it is checked separately)
check_empty_file "documents/drafts/notes.txt"
check_empty_file "documents/drafts/todo.txt"

# Task F - summary.txt content
if [ -f "$ROOT/reports/summary.txt" ]; then
  ok "reports/summary.txt exists"
  slines=$(wc -l < "$ROOT/reports/summary.txt")
  if [ "$slines" -ge 5 ]; then ok "summary.txt has $slines lines (5+ required)"; else bad "summary.txt has only $slines lines (5+ required)"; fi
  for word in completed pending review; do
    if grep -qi "$word" "$ROOT/reports/summary.txt"; then ok "summary.txt contains '$word'"; else bad "summary.txt is missing the word '$word'"; fi
  done
else
  bad "Missing file: reports/summary.txt"
fi

# Task E - permissions
check_mode "documents/student_info.txt" "644"
check_mode "reports" "755"

todo_perm=$(stat -c '%A' "$ROOT/documents/drafts/todo.txt" 2>/dev/null || echo "----------")
if [ "${todo_perm:5:1}" != "w" ] && [ "${todo_perm:8:1}" != "w" ]; then
  ok "todo.txt has no write permission for group or others ($todo_perm)"
else
  bad "todo.txt still allows group/other write ($todo_perm)"
fi

echo "-----------------------------------------"
echo "Passed: $PASS  Failed: $FAIL"
[ "$FAIL" -eq 0 ]
