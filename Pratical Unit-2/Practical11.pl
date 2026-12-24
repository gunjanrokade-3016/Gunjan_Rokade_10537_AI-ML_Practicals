% Experiment 11: Map Coloring using CSP and Backtracking

% Available Colors
color(red).
color(green).
color(blue).

% Adjacent Regions
adjacent(a, b).
adjacent(a, c).
adjacent(b, c).
adjacent(b, d).
adjacent(c, d).

% Check Different Colors
different(X, Y) :-
    X \= Y.

% Map Coloring Rules
map_coloring(A, B, C, D) :-
    color(A),
    color(B),
    color(C),
    color(D),
    different(A, B),
    different(A, C),
    different(B, C),
    different(B, D),
    different(C, D).