:- [rules].

:- dynamic wumpusSight/1.
:- dynamic wumpusSmell/1.

% TEST: Hit without any sight or smell - should FAIL
action(1, forward).
action(2, forward).
action(3, hit).

