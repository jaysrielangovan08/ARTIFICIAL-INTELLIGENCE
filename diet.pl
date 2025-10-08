% --- Knowledge Base: Diet Suggestion System ---

% Facts: disease(DiseaseName).
disease(diabetes).
disease(hypertension).
disease(obesity).
disease(anemia).
disease(heart_disease).

% Rules: diet(Disease, SuggestedDiet)
diet(diabetes, 'Eat whole grains, leafy vegetables, nuts, and avoid sugar and white rice.').
diet(hypertension, 'Eat fruits, vegetables, oats; reduce salt and avoid processed foods.').
diet(obesity, 'Eat high-protein, low-carb foods; avoid fried and junk foods.').
diet(anemia, 'Eat iron-rich foods like spinach, liver, and jaggery; include vitamin C for absorption.').
diet(heart_disease, 'Eat fiber-rich foods, omega-3 fatty acids; avoid saturated fats and red meat.').

% Rule to suggest diet based on disease
suggest_diet(Disease) :-
    diet(Disease, Suggestion),
    write('For '), write(Disease), write(', the suggested diet is:'), nl,
    write(Suggestion), nl.

% Rule for unknown disease
suggest_diet(Disease) :-
    \+ diet(Disease, _),
    write('No diet information available for '), write(Disease), write('.'), nl.
