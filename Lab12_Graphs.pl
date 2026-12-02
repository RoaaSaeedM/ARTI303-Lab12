% Task 1: Find paths between cities in the directed graph.
% Use 'Qatif' for the node labelled Al-Qatif, as in the lab queries.

% Facts: each road follows an arrow in the graph.
% Fact order preserves the answer order shown in the assignment.
road('Makkah', 'Madinah').
road('Makkah', 'Riyadh').
road('Madinah', 'Makkah').
road('Madinah', 'Taif').
road('Madinah', 'Tabuk').
road('Taif', 'Dammam').
road('Taif', 'Tabuk').
road('Tabuk', 'Taif').
road('Dammam', 'Qatif').
road('Dammam', 'Riyadh').
road('Riyadh', 'Dammam').
road('Qatif', 'Madinah').
road('Qatif', 'Dammam').

% travel(From, To, Path): return a path in start-to-destination order.
% Backtracking returns every simple path (no repeated cities).
travel(From, To, Path) :-
    path(From, To, [From], ReversedPath),
    reverse(ReversedPath, Path).

% Base case: the destination has been reached.
path(City, City, Visited, Visited).

% Recursive case: follow a directed road to an unvisited city.
path(From, To, Visited, Path) :-
    road(From, Next),
    \+ member(Next, Visited),
    path(Next, To, [Next|Visited], Path).

% Required queries (enter at the Prolog prompt after loading this file):
% ?- travel('Dammam', 'Madinah', P).
% ?- travel('Riyadh', 'Makkah', P).
% ?- travel('Makkah', 'Riyadh', P).
% ?- travel('Makkah', 'Madinah', P).
