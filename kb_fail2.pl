:- [rules].

:- dynamic wumpusSight/1.
:- dynamic wumpusSmell/1.

% TEST: Hit with sight but NO smell - should FAIL
wumpusSight(1).
action(1, forward).
action(2, forward).
action(3, hit).

