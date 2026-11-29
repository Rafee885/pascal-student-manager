# Pascal Student Manager

A console program in **Free Pascal** that manages simple student records using a typed binary file. It shows records, file I/O, procedures and menu-driven control flow.

## Features
- Add a student (ID, name, CGPA with range validation)
- List all students in a formatted table
- Find the student with the highest CGPA
- Data persists in `students.dat` (created automatically)

## Build and run
Install the Free Pascal compiler (`fpc`), then:
```bash
fpc students.pas
./students
```

## Concepts used
- `record` and `file of` typed files
- `Assign`, `Reset`, `Rewrite`, `Seek`, `Read`, `Write`
- `Format` for aligned output
- Menu loop with `repeat ... until`

## Author
Rayhan Zaman Rafee, https://github.com/Rafee885
