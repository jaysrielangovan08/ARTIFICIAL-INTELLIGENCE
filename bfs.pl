% --- BEST FIRST SEARCH IN PROLOG ---
% Representation: best_first(Start, Goal, Path, Cost)

% Each node has heuristic values (lower = closer to goal)
% Format: h(Node, HeuristicValue)

h(a, 10).
h(b, 8).
h(c, 5).
h(d, 7).
h(e, 3).
h(f, 6).
h(g, 5).
h(h, 3).
h(i, 1).
h(j, 0).   % Goal node has 0 heuristic value

% Graph connections (edges)
% edge(Node1, Node2, Cost)
edge(a, b, 2).
edge(a, c, 4).
edge(b, d, 3).
edge(b, e, 5).
edge(c, f, 6).
edge(c, g, 1).
edge(d, h, 3).
edge(e, i, 2).
edge(g, j, 4).
edge(h, j, 5).

% --- Best First Search Algorithm ---

best_first(Start, Goal, Path) :-
    bestfs([[Start]], Goal, Path).

% If current path leads to Goal
bestfs([[Goal | Rest] | _], Goal, Path) :-
    reverse([Goal | Rest], Path),
    write('Best path found: '), write(Path), nl.

% Otherwise, expand the current path
bestfs([CurrentPath | OtherPaths], Goal, Path) :-
    CurrentPath = [CurrentNode | _],
    findall([NextNode | CurrentPath],
            (edge(CurrentNode, NextNode, _),
             \+ member(NextNode, CurrentPath)),
            NewPaths),
    append(OtherPaths, NewPaths, TempPaths),
    sort_paths(TempPaths, SortedPaths),
    bestfs(SortedPaths, Goal, Path).

% Sort paths based on heuristic values of their first node
sort_paths(Paths, Sorted) :-
    map_list_to_pairs(heuristic_value, Paths, Pairs),
    keysort(Pairs, SortedPairs),
    pairs_values(SortedPairs, Sorted).

heuristic_value([Node | _], H) :- h(Node, H).
