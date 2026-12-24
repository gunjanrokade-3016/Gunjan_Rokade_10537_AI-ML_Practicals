% Experiment 3: Perform Append, Reverse, Member Search and List Length Operations

% Append two lists
append_list([], L, L).
append_list([H|T], L, [H|R]) :-
    append_list(T, L, R).

% Reverse a list
reverse_list([], []).
reverse_list([H|T], R) :-
    reverse_list(T, RT),
    append_list(RT, [H], R).

% Search an element in a list
member_search(X, [X|_]).
member_search(X, [_|T]) :-
    member_search(X, T).

% Find length of a list
list_length([], 0).
list_length([_|T], N) :-
    list_length(T, N1),
    N is N1 + 1.