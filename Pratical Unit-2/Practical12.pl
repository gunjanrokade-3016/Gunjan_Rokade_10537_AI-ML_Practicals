% Experiment 12: N-Queens Problem Using Backtracking

% Check that no two queens attack each other
safe([], _).

safe([Q|Others], Col) :-
    Q =\= Col,
    abs(Q - Col) =\= 1,
    safe(Others, Col).

% Solve N-Queens Problem
queens(N, Solution) :-
    numlist(1, N, Columns),
    place_queens(N, Columns, [], Solution).

% Place queens row by row
place_queens(0, _, Solution, Solution).

place_queens(N, Columns, Placed, Solution) :-
    N > 0,
    member(Col, Columns),
    safe(Placed, Col),
    N1 is N - 1,
    place_queens(N1, Columns, [Col|Placed], Solution).