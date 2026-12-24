% Experiment 1: Student-Course Knowledge Base

% Facts
student(gaurav).
student(rahul).
student(aman).

course(java).
course(python).
course(prolog).

% Predicates
enrolled(gaurav, java).
enrolled(rahul, python).
enrolled(aman, prolog).

% Rules
student_enrolled(X, Y) :-
    student(X),
    enrolled(X, Y),
    course(Y).