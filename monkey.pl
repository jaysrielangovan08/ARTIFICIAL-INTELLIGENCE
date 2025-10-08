% --- Monkey and Banana Problem ---
% The monkey wants to get the banana hanging from the ceiling.
% Actions: walk, push box, climb box, grasp banana.

% State representation: state(MonkeyPosition, BoxPosition, MonkeyOnBox, HasBanana)

% Initial state:
% Monkey at door, box at window, monkey not on box, no banana yet.
% Goal state:
% Monkey has the banana.

% Move 1: Monkey walks from one place to another
move(state(at(X), BoxPos, onfloor, hasnot),
     walk(X, Y),
     state(at(Y), BoxPos, onfloor, hasnot)).

% Move 2: Monkey pushes the box from one place to another
move(state(at(X), at(X), onfloor, hasnot),
     push(X, Y),
     state(at(Y), at(Y), onfloor, hasnot)).

% Move 3: Monkey climbs onto the box
move(state(at(X), at(X), onfloor, hasnot),
     climb,
     state(at(X), at(X), onbox, hasnot)).

% Move 4: Monkey grasps the banana when on the box and under the banana
move(state(at(middle), at(middle), onbox, hasnot),
     grasp,
     state(at(middle), at(middle), onbox, has)).

% Recursive rule to find sequence of moves from current state to goal state
canget(state(_, _, _, has)) :-
    write('Monkey has got the banana!'), nl.

canget(State1) :-
    move(State1, Move, State2),
    write('Monkey performs action: '), write(Move), nl,
    canget(State2).
