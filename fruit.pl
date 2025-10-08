% --- Knowledge Base: Fruits and their colors ---

fruit_color(apple, red).
fruit_color(banana, yellow).
fruit_color(grape, purple).
fruit_color(orange, orange).
fruit_color(guava, green).
fruit_color(watermelon, green).
fruit_color(strawberry, red).
fruit_color(mango, yellow).

% --- Rule to find color of a fruit ---
color_of(Fruit) :-
    fruit_color(Fruit, Color),
    write(Fruit), write(' is '), write(Color), write(' in color.'), nl.

% --- Rule to find fruits of a particular color ---
fruits_with_color(Color) :-
    fruit_color(Fruit, Color),
    write(Fruit), write(' is '), write(Color), write(' in color.'), nl,
    fail.   % fail forces Prolog to backtrack and find all matches
fruits_with_color(_).
