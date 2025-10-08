% Knowledge Base: Birds and their flying ability

% Facts: can_fly(Bird) means the bird can fly
can_fly(sparrow).
can_fly(parrot).
can_fly(pigeon).
can_fly(eagle).
can_fly(crow).

% Facts: cannot_fly(Bird) means the bird cannot fly
cannot_fly(penguin).
cannot_fly(ostrich).
cannot_fly(kiwi).
cannot_fly(emus).

% Rule to check if a bird can fly
bird_fly(Bird) :-
    can_fly(Bird),
    write(Bird), write(' can fly.'), nl.

bird_fly(Bird) :-
    cannot_fly(Bird),
    write(Bird), write(' cannot fly.'), nl.

bird_fly(Bird) :-
    \+ can_fly(Bird),
    \+ cannot_fly(Bird),
    write('No information about '), write(Bird), write('.'), nl.
