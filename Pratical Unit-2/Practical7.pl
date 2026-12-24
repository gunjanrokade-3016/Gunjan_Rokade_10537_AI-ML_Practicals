% Experiment 7: Greedy Best-First Search using Heuristic Function

% Graph Connections
edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(c, g).
edge(d, h).
edge(e, h).
edge(f, h).
edge(g, h).

% Heuristic Values
heuristic(a, 7).
heuristic(b, 6).
heuristic(c, 4).
heuristic(d, 5).
heuristic(e, 3).
heuristic(f, 2).
heuristic(g, 1).
heuristic(h, 0).

% Undirected Graph
connected(X, Y) :- edge(X, Y).
connected(X, Y) :- edge(Y, X).

% Greedy Best-First Search
greedy_best_first(Start, Goal, Path) :-
    greedy_search([ [Start] ], Goal, RevPath),
    reverse(RevPath, Path).

greedy_search([[Goal|Rest]|_], Goal, [Goal|Rest]).

greedy_search([Path|Queue], Goal, Result) :-
    Path = [Current|_],
    findall(
        [Next|Path],
        (connected(Current, Next),
         \+ member(Next, Path)),
        NewPaths
    ),
    append(Queue, NewPaths, AllPaths),
    sort_paths(AllPaths, SortedPaths),
    greedy_search(SortedPaths, Goal, Result).

% Sort paths according to heuristic value
sort_paths(Paths, Sorted) :-
    findall(H-P,
        (member(P, Paths),
         P = [Node|_],
         heuristic(Node, H)),
        Pairs),
    keysort(Pairs, SortedPairs),
    extract_paths(SortedPairs, Sorted).

extract_paths([], []).
extract_paths([_-P|T], [P|R]) :-
    extract_paths(T, R).