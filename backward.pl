% --- Knowledge Base: Facts and Rules ---

% Facts
fact(sunny).
fact(warm).

% Rules: if Conditions then Conclusion
rule([sunny, warm], go_for_walk).
rule([rainy], stay_inside).
rule([snowy], build_snowman).

% --- Backward Chaining Inference ---

% Check if a Goal can be proved
prove(Goal) :-
    fact(Goal).            % If Goal is a known fact
prove(Goal) :-
    rule(Conditions, Goal),  % If Goal can be inferred from a rule
    prove_all(Conditions).

% Check all conditions
prove_all([]).
prove_all([H|T]) :-
    prove(H),
    prove_all(T).

% --- Queries ---
% Example query to see if we can go for a walk:
% ?- prove(go_for_walk).
