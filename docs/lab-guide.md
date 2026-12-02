# Lab Command Cheat-Sheet

Run everything from your home directory (`cd ~`).

## Task A - Explore the FHS
```bash
pwd
ls /
ls -ld /home /etc /var /tmp /usr
cd ~
pwd
```

## Task B - Directory structure
```bash
mkdir linux_practical
mkdir linux_practical/documents linux_practical/reports linux_practical/backup
mkdir -p linux_practical/documents/drafts
ls -R linux_practical
```

## Task C - Files
```bash
nano linux_practical/documents/student_info.txt      # 4+ lines, Ctrl+O, Enter, Ctrl+X
touch linux_practical/documents/drafts/notes.txt linux_practical/documents/drafts/todo.txt
touch linux_practical/reports/summary.txt
ls -l linux_practical/documents/drafts linux_practical/reports
wc -c linux_practical/documents/drafts/notes.txt linux_practical/documents/drafts/todo.txt linux_practical/reports/summary.txt
```

## Task D - Inspect
```bash
ls linux_practical/documents
ls -l linux_practical/documents
ls -a ~
ls -lhR linux_practical
```

## Task E - Permissions
```bash
chmod 644 linux_practical/documents/student_info.txt
chmod 755 linux_practical/reports
chmod go-w linux_practical/documents/drafts/todo.txt
ls -l linux_practical/documents linux_practical/documents/drafts
ls -ld linux_practical/reports
```

## Task F - Find and filter
```bash
find linux_practical -type f
find linux_practical -type f -name '*.txt'
find linux_practical -type f -empty
grep -i "linux" linux_practical/documents/student_info.txt
nano linux_practical/reports/summary.txt
grep -i 'pending' linux_practical/reports/summary.txt
sort linux_practical/reports/summary.txt
wc -l linux_practical/reports/summary.txt
```

## Task G - Final check
```bash
ls -laR linux_practical
bash scripts/verify_workspace.sh
```
