:- [rules].

:- dynamic wumpusSight/1.
:- dynamic wumpusSmell/1.

% TEST: Hit with smell but NOT in sight range - should FAIL
wumpusSmell(1).
action(1, forward).
action(2, forward).
action(3, hit).

