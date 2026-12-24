% Experiment 5: Student Performance Analysis Using Rule-Based Reasoning

% Student Marks
marks(gaurav, 95).
marks(rahul, 75).
marks(aman, 60).
marks(priya, 45).
marks(rohit, 30).
marks(neha, 85).

% Rules for Student Classification

% Topper: Marks 85 or above
topper(X) :-
    marks(X, M),
    M >= 85.

% Average: Marks between 50 and 84
average(X) :-
    marks(X, M),
    M >= 50,
    M < 85.

% Fail: Marks below 50
fail(X) :-
    marks(X, M),
    M < 50.