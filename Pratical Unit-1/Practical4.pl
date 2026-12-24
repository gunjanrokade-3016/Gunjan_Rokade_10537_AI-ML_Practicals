% Experiment 4: College Timetable Knowledge Base

% Faculty Information
faculty(rahul, computer_science).
faculty(priya, mathematics).
faculty(amit, artificial_intelligence).
faculty(neha, physics).

% Subject Information
subject(java, computer_science).
subject(mathematics, mathematics).
subject(machine_learning, artificial_intelligence).
subject(physics, physics).

% Classroom Information
classroom(java, room101).
classroom(mathematics, room102).
classroom(machine_learning, lab1).
classroom(physics, room103).

% Timetable Information
timetable(monday, 9, java).
timetable(monday, 10, mathematics).
timetable(tuesday, 9, machine_learning).
timetable(tuesday, 10, physics).

% Faculty teaching a subject
teaches(F, S) :-
    faculty(F, D),
    subject(S, D).

% Find classroom of a subject
subject_room(S, R) :-
    classroom(S, R).

% Find subject on a particular day and time
class_schedule(Day, Time, Subject) :-
    timetable(Day, Time, Subject).

% Find faculty teaching a subject
subject_faculty(S, F) :-
    teaches(F, S).