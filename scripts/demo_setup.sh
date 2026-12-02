#!/usr/bin/env bash
# demo_setup.sh - builds a sample finished workspace so the verifier and the
# GitHub workflow can be tested. Students do NOT need this; do the lab by hand.
# Usage: bash scripts/demo_setup.sh <target-directory>
set -eu

ROOT="${1:?Usage: demo_setup.sh <target-directory>}"

mkdir -p "$ROOT"
mkdir "$ROOT/documents" "$ROOT/reports" "$ROOT/backup"
mkdir -p "$ROOT/documents/drafts"

printf '%s\n' \
  "Student name: Demo Student" \
  "Course: Linux Fundamentals" \
  "Date: 2026-01-01" \
  "Topic: Linux file permissions" > "$ROOT/documents/student_info.txt"

touch "$ROOT/documents/drafts/notes.txt" "$ROOT/documents/drafts/todo.txt"

printf '%s\n' \
  "Task A completed" \
  "Task B completed" \
  "Task C pending" \
  "Report ready for review" \
  "Final check pending" > "$ROOT/reports/summary.txt"

chmod 644 "$ROOT/documents/student_info.txt"
chmod 755 "$ROOT/reports"
chmod go-w "$ROOT/documents/drafts/todo.txt"

echo "Demo workspace created at $ROOT"
