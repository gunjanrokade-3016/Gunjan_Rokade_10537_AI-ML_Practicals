% Experiment 2: Arithmetic Operations, Factorial and Fibonacci Series Using Recursion

% Basic Arithmetic Operations
add(X, Y, R) :-
    R is X + Y.

subtract(X, Y, R) :-
    R is X - Y.

multiply(X, Y, R) :-
    R is X * Y.

divide(X, Y, R) :-
    Y =\= 0,
    R is X / Y.

% Factorial using Recursion
factorial(0, 1).

factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

% Fibonacci using Recursion
fibonacci(0, 0).

fibonacci(1, 1).

fibonacci(N, F) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fibonacci(N1, F1),
    fibonacci(N2, F2),
    F is F1 + F2.

% Generate Fibonacci Series
fib_series(0, []).

fib_series(N, L) :-
    N > 0,
    N1 is N - 1,
    fib_series(N1, L1),
    fibonacci(N1, F),
    append(L1, [F], L).