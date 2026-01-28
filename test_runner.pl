:- [rules].  % all rules loaded once

run(KBFile) :-
    retractall(action(_,_)),
    retractall(wumpusSight(_)),
    retractall(wumpusSmell(_)),
    retractall(bump(_)),
    [KBFile].