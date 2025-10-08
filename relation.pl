% --- FACTS ---

% Gender
female(pam).
female(liz).
female(ann).
female(pat).

male(tom).
male(bob).
male(jim).

% Parent relationships
% parent(Parent, Child)
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% --- RULES ---

% Mother relation
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% Father relation
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% Grandfather relation
grandfather(GF, Grandchild) :-
    male(GF),
    parent(GF, Parent),
    parent(Parent, Grandchild).

% Grandmother relation
grandmother(GM, Grandchild) :-
    female(GM),
    parent(GM, Parent),
    parent(Parent, Grandchild).

% Sister relation
sister(Sis, Person) :-
    female(Sis),
    parent(Parent, Sis),
    parent(Parent, Person),
    Sis \= Person.

% Brother relation
brother(Bro, Person) :-
    male(Bro),
    parent(Parent, Bro),
    parent(Parent, Person),
    Bro \= Person.
