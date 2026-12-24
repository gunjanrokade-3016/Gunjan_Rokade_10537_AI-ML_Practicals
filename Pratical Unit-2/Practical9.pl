% Experiment 9: Hill Climbing Algorithm

% Objective Function
% Find maximum value of f(X) = -(X-5)*(X-5) + 25

objective(X, Y) :-
    Y is -((X-5)*(X-5)) + 25.

% Generate Neighbours
neighbour(X, N) :-
    N is X + 1.

neighbour(X, N) :-
    N is X - 1.

% Hill Climbing Algorithm
hill_climb(X, Best) :-
    objective(X, Y),
    findall(N, neighbour(X, N), Neighbours),
    best_neighbour(Neighbours, X, Y, Next),
    (Next =:= X ->
        Best = X
    ;
        hill_climb(Next, Best)
    ).

% Find Best Neighbour
best_neighbour([], X, _, X).

best_neighbour([N|T], X, Y, Best) :-
    objective(N, NY),
    (NY > Y ->
        best_neighbour(T, N, NY, Best)
    ;
        best_neighbour(T, X, Y, Best)
    ).