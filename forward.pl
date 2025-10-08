% --- Knowledge Base: Facts and Rules ---

% Initial Facts
fact(sunny).
fact(warm).

% Rules
% Rule format: if conditions are true, then conclusion is true
rule([sunny, warm], go_for_walk).
rule([rainy], stay_inside).
rule([snowy], build_snowman).

% --- Forward Chaining Inference Engine ---

% Main forward chaining loop
forward_chain :-
    findall(Conclusion, infer(Conclusion), Conclusions),
    write('Inferred facts:'), nl,
    print_list(Conclusions).

% Infer a new fact if its conditions are satisfied
infer(Conclusion) :-
    rule(Conditions, Conclusion),
    satisfied(Conditions),
    \+ fact(Conclusion),     % Only infer new facts
    assert(fact(Conclusion)).

% Check if all conditions are satisfied
satisfied([]).
satisfied([H|T]) :-
    fact(H),
    satisfied(T).

% Print list of inferred facts
print_list([]).
print_list([H|T]) :-
    write('- '), write(H), nl,
    print_list(T).
