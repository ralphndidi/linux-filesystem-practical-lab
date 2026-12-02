# Written Answers

**Student name:** Raphael Ndidi-Uboma
**Class / Group:** NIIT Enugu Cybersecurity
**Date:** December 2, 2026

## Task A - FHS descriptions (one sentence each)
- `/home`: Holds the personal home directories and files of each user
- `/etc`: Holds system-wide configuration files
- `/var`: Holds variable data that changes while the system runs, such as logs, caches and spool files
- `/tmp`: Holds temporary files that programs create; usually cleared on reboot
- `/usr`: Holds installed programs, libraries and documentation shared by all users

## Task D - Fields shown by `ls -l`
- Permissions: -rw-rw-r--
- Owner: uche
- Group: uche
- Size: 102
- Date: Dec 1 18:53

## Task E - chmod commands used and what the values mean
```R = 4, w = 2, x = 1        Add them up fo each owner, group or others
   644	                     Owner 6 (read+write), group 4 (read), others 4 (read) = -rw-r--r--
   755                        Owner 7 (read+write+execute), group 5 (read+execute), others (read+execute) = drwxr-xr-x
   go-w                       g=group, o=others, minus sign removes, w=write. So group and others lose write


## Reflection questions
1. What is the general purpose of /etc and /var?
   Answer: /etc stores system-wide configuration files. /var stores variable data that changes during operation, such as logs, caches and spool files
2. What is the difference between mkdir and touch?
   Answer: mkdir creates directories, touch creates an empty file (or updates an existing file’s timestamp)
3. What is the difference between ls -l and ls -a?
   Answer: ls -l shows detailed information (permissions, owner, size, date). ls -a shows hidden entries whose names start with a dot
4. What does execute (x) permission allow a user to do on a directory?
   Answer: It lets a user enter the directory (cd into it) and access items inside it by name. Without it you cannot open files in the directory even if you can see their names.

5. How is grep different from find?
   Answer: find searches for files and directories by name, type, size, etc. grep searches the text inside files for matching lines
6. What does the pipe symbol (|) do in a command?
   Answer: The pipe sends the output of the command on its left to become the input of the command on its right, e.g. ls -l | wc -l.

