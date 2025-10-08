% Knowledge Base: Database linking Student, Teacher, and Subject Code

% Facts: student_teacher(Student, Teacher, SubjectCode).
student_teacher('Arun', 'Mr. Raj', 'CS101').
student_teacher('Beena', 'Mrs. Latha', 'CS102').
student_teacher('Charan', 'Mr. Raj', 'CS101').
student_teacher('Divya', 'Dr. Meena', 'CS103').
student_teacher('Farhan', 'Mrs. Latha', 'CS102').

% Rule to display all records
show_all :-
    student_teacher(Student, Teacher, Code),
    write('Student: '), write(Student),
    write(', Teacher: '), write(Teacher),
    write(', Subject Code: '), write(Code), nl,
    fail.
show_all.

% Rule to find all students taught by a specific teacher
students_of(Teacher) :-
    student_teacher(Student, Teacher, Code),
    write(Student), write(' (Subject: '), write(Code), write(')'), nl,
    fail.
students_of(_).

% Rule to find teacher of a specific student
teacher_of(Student) :-
    student_teacher(Student, Teacher, Code),
    write(Student), write(' is taught by '), write(Teacher),
    write(' (Subject: '), write(Code), write(')'), nl.

% Rule to find all students studying a particular subject
students_in_subject(Code) :-
    student_teacher(Student, Teacher, Code),
    write(Student), write(' - Teacher: '), write(Teacher), nl,
    fail.
students_in_subject(_).
