% Experiment 10: Simulated Annealing Algorithm

% Objective Function
objective(X, Y) :-
    Y is -(X*X) + 10*X + 5*sin(3*X).

% Generate Neighbours
neighbour(X, N) :-
    N is X + 1.
neighbour(X, N) :-
    N is X - 1.

% Hill Climbing Algorithm
hill_climbing(X, Best) :-
    objective(X, Y),
    findall(N, neighbour(X, N), Ns),
    best_neighbour(Ns, X, Y, Next),
    (Next =:= X ->
        Best = X
    ;
        hill_climbing(Next, Best)
    ).

best_neighbour([], X, _, X).
best_neighbour([N|T], X, Y, Best) :-
    objective(N, NY),
    (NY > Y ->
        best_neighbour(T, N, NY, Best)
    ;
        best_neighbour(T, X, Y, Best)
    ).

% Simulated Annealing
simulated_annealing(X, Best) :-
    anneal(X, 100.0, Best).

anneal(X, T, Best) :-
    (T < 0.1 ->
        Best = X
    ;
        neighbour(X, N),
        objective(X, Y1),
        objective(N, Y2),
        Delta is Y2 - Y1,
        (Delta > 0 ->
            Next = N
        ;
            random(R),
            P is exp(Delta / T),
            (R < P -> Next = N ; Next = X)
        ),
        NewT is T * 0.9,
        anneal(Next, NewT, Best)
    ).