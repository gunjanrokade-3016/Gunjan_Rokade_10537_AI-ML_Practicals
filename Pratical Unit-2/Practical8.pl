% Experiment 8: A* Search Algorithm

% Graph Connections with Costs
edge(a, b, 2).
edge(a, c, 4).
edge(b, d, 3).
edge(b, e, 5).
edge(c, f, 2).
edge(d, g, 4).
edge(e, g, 2).
edge(f, g, 3).

% Heuristic Values
heuristic(a, 7).
heuristic(b, 6).
heuristic(c, 4).
heuristic(d, 4).
heuristic(e, 2).
heuristic(f, 3).
heuristic(g, 0).

% Undirected Graph
connected(X, Y, C) :- edge(X, Y, C).
connected(X, Y, C) :- edge(Y, X, C).

% A* Search
astar(Start, Goal, Path, Cost) :-
    heuristic(Start, H),
    astar_search([[H, 0, [Start]]], Goal, RevPath, Cost),
    reverse(RevPath, Path).

astar_search([[_, Cost, [Goal|Rest]]|_], Goal,
             [Goal|Rest], Cost).

astar_search([[_, G, [Current|Rest]]|Queue], Goal,
             Path, Cost) :-
    findall(
        [F, NewG, [Next,Current|Rest]],
        (connected(Current, Next, C),
         \+ member(Next, [Current|Rest]),
         NewG is G + C,
         heuristic(Next, H),
         F is NewG + H),
        NewPaths
    ),
    append(Queue, NewPaths, AllPaths),
    sort(AllPaths, Sorted),
    astar_search(Sorted, Goal, Path, Cost).