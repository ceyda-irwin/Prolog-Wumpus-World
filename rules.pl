:- discontiguous location/3.
:- discontiguous direction/2.
:- discontiguous wallInFront/1.
:- discontiguous inRowOrColumn/2.
:- discontiguous isWinner/1.
:- discontiguous isWumpus/2.
:- discontiguous isEdge/2.
:- discontiguous notWumpus/2.
:- discontiguous onlyOption/2.
:- discontiguous wumpusSmellPos/2.

:- dynamic action/2.
:- dynamic bump/1.

location(1, 1, 1).
direction(1, east).

% calculate the direction of the agent based on the action
direction(T1, south) :-
T0 is T1 - 1,
T1 > 1,
(
    (action(T0, clockWise), direction(T0, east));
    (action(T0, counterClockWise), direction(T0, west));
    (action(T0, forward), direction(T0, south));
    (action(T0, hit), direction(T0, south))
).

direction(T1, west) :-
T0 is T1 - 1,
T1 > 1,
(
    (action(T0, clockWise), direction(T0, south));
    (action(T0, counterClockWise), direction(T0, north));
    (action(T0, forward), direction(T0, west));
    (action(T0, hit), direction(T0, west))
).

direction(T1, north) :-
T0 is T1 - 1,
T1 > 1,
(
    (action(T0, clockWise), direction(T0, west));
    (action(T0, counterClockWise), direction(T0, east));
    (action(T0, forward), direction(T0, north));
    (action(T0, hit), direction(T0, north))
).

direction(T1, east) :-
T0 is T1 - 1,
T1 > 1,
(
    (action(T0, clockWise), direction(T0, north));
    (action(T0, counterClockWise), direction(T0, south));
    (action(T0, forward), direction(T0, east));
    (action(T0, hit), direction(T0, east))
).

% calculate the location of the agent based on the action
location(T1, Row, Column) :-
T0 is T1 - 1,
T1 > 1,
(
    (action(T0, hit), location(T0, Row, Column));
    (action(T0, clockWise), location(T0, Row, Column));
    (action(T0, counterClockWise), location(T0, Row, Column));
    (location(T0, Row, Column), action(T0, forward), bump(T1));
    (action(T0, forward), direction(T0, north), not(bump(T1)), location(T0, RowSouth, Column), Row is RowSouth - 1);
    (action(T0, forward), direction(T0, east), not(bump(T1)), location(T0, Row, ColumnWest), Column is ColumnWest + 1);
    (action(T0, forward), direction(T0, south), not(bump(T1)), location(T0, RowNorth, Column), Row is RowNorth + 1);
    (action(T0, forward), direction(T0, west), not(bump(T1)), location(T0, Row, ColumnEast), Column is ColumnEast - 1)
).

% calculate if wall in location based on bump
isWall(Row, Column) :-
action(T0, forward),
T1 is T0 + 1,
bump(T1),
T1 > 1,
(
    (RowSouth is Row + 1, location(T0, RowSouth, Column), direction(T0, north));
    (ColumnWest is Column - 1, location(T0, Row, ColumnWest), direction(T0, east));
    (RowNorth is Row - 1, location(T0, RowNorth, Column), direction(T0, south));
    (ColumnEast is Column + 1, location(T0, Row, ColumnEast), direction(T0, west))
).

% calculate if wall in front of the agent at that time
wallInFront(T1) :-
    location(T1, Row, Column),
    direction(T1, Dir),
    (
        (Dir = north, RowW is Row - 1, ColumnW = Column);
        (Dir = south, RowW is Row + 1, ColumnW = Column);
        (Dir = east,  RowW = Row,     ColumnW is Column + 1);
        (Dir = west,  RowW = Row,     ColumnW is Column - 1)
    ),
    isWall(RowW, ColumnW).

% calculate possible wumpus locations based on sight and direction, 4 adjacent cells
inRowOrColumn(Row, ColumnRange) :-
    wumpusSight(T), 
    location(T, Row, Column), 
    direction(T, east), 
    (Offset = 1 ; Offset = 2 ; Offset = 3 ; Offset = 4),  
    ColumnRange is Column + Offset, 
    ColumnRange > 0.

inRowOrColumn(Row, ColumnRange) :-
    wumpusSight(T), 
    location(T, Row, Column), 
    direction(T, west), 
    (Offset = 1 ; Offset = 2 ; Offset = 3 ; Offset = 4),
    ColumnRange is Column - Offset, 
    ColumnRange > 0.

inRowOrColumn(RowRange, Column) :-
    wumpusSight(T), 
    location(T, Row, Column), 
    direction(T, north), 
    (Offset = 1 ; Offset = 2 ; Offset = 3 ; Offset = 4),
    RowRange is Row - Offset, 
    RowRange > 0.

inRowOrColumn(RowRange, Column) :-
    wumpusSight(T), 
    location(T, Row, Column), 
    direction(T, south), 
    (Offset = 1 ; Offset = 2 ; Offset = 3 ; Offset = 4),
    RowRange is Row + Offset, 
    RowRange > 0.

% calculate if that locaiton is the edge of the adjacent 4 cells
isEdge(RowRange, ColumnRange) :-
    wumpusSight(T),
    inRowOrColumn(RowRange, ColumnRange), 
    location(T, Row, Column), 
    direction(T, Dir),
(
    (Dir = east,   Offset is ColumnRange - Column);
    (Dir = west,   Offset is Column - ColumnRange);
    (Dir = north,  Offset is RowRange - Row);
    (Dir = south,  Offset is Row - RowRange)
),
    (Offset =:= 1 ; Offset =:= 4).

% at which location did we smell wumpus
wumpusSmellPos(Row, Column) :-
    wumpusSmell(T),
    location(T, Row, Column).


% notWumpus: if agent visited an adjacent cell without smell, then (Row,Column) is not Wumpus
notWumpus(Row, Column) :-
    (action(T, _); T = 1), 
    (
        (RowSouth is Row + 1, location(T, RowSouth, Column), not(wumpusSmell(T)));
        (ColumnWest is Column - 1, location(T, Row, ColumnWest), not(wumpusSmell(T)));
        (RowNorth is Row - 1, location(T, RowNorth, Column), not(wumpusSmell(T)));
        (ColumnEast is Column + 1, location(T, Row, ColumnEast), not(wumpusSmell(T)))
    ).

% only option that makes sense for the wumpus to be in
onlyOption(Row, Column) :-

inRowOrColumn(Row, Column),
not(notWumpus(Row, Column)),
(
not((inRowOrColumn(Row2, Column2), not(notWumpus(Row2, Column2)), (Row2 \= Row ; Column2 \= Column)))
).

% Is Wumpus seen only once
singleWumpusSight :-
    wumpusSight(T1),
    \+ (wumpusSight(T2), T2 \= T1).


% isWumpus rules:
% isWumpus if both sight and smell are true at same time
isWumpus(Row, Column) :-
    wumpusSight(T),
    wumpusSmell(T),
    location(T, CurrentRow, CurrentCol),
    direction(T, Dir),
    (
        (Dir = south, Row is CurrentRow + 1, Column = CurrentCol);
        (Dir = west, Row = CurrentRow, Column is CurrentCol - 1);
        (Dir = north, Row is CurrentRow - 1, Column = CurrentCol);
        (Dir = east, Row = CurrentRow, Column is CurrentCol + 1)
    ).


% iswumpus if it is the only possible option
isWumpus(Row, Column) :-
    onlyOption(Row, Column).

% isWumpus if smell position is in sight range and adjacent to smell
isWumpus(Row, Column) :-
    wumpusSmell(T),
    location(T, CurrentRow, CurrentCol),
    inRowOrColumn(Row, Column),  % Must be in sight range
    % Must be adjacent to agent (because of smell)
    (
        (Row is CurrentRow + 1, Column = CurrentCol);
        (Row is CurrentRow - 1, Column = CurrentCol);
        (Row = CurrentRow, Column is CurrentCol + 1);
        (Row = CurrentRow, Column is CurrentCol - 1)
    ),
    not((Row = CurrentRow, Column = CurrentCol)).

% isWumpus if we have smell from position outside sight area, and wumpus is in sight area
isWumpus(WumpusRow, WumpusColumn) :-
    wumpusSmell(T),
    location(T, Row, Column),
    not(inRowOrColumn(Row, Column)),
    direction(T, Dir),
    (
        (Dir = south, WumpusRow is Row + 1, WumpusColumn = Column);
        (Dir = west, WumpusRow = Row, WumpusColumn is Column - 1);
        (Dir = north, WumpusRow is Row - 1, WumpusColumn = Column);
        (Dir = east, WumpusRow = Row, WumpusColumn is Column + 1)
    ),
    inRowOrColumn(WumpusRow, WumpusColumn).


% isWumpus if at edge position with smell 
isWumpus(WumpusRow, WumpusColumn) :-
    wumpusSmell(T),
    location(T, Row, Column),
    isEdge(Row, Column),
    % Try all 4 adjacent positions (smell comes from any direction)
    (
        (WumpusRow is Row + 1, WumpusColumn = Column);
        (WumpusRow is Row - 1, WumpusColumn = Column);
        (WumpusRow = Row, WumpusColumn is Column + 1);
        (WumpusRow = Row, WumpusColumn is Column - 1)
    ),
    inRowOrColumn(WumpusRow, WumpusColumn).


% isWinner kuralı
isWinner(T) :-
    singleWumpusSight,
    action(T, hit),
    location(T, Row, Column),
    direction(T, Dir),
    (
        (Dir = north, WumpusRow is Row - 1, WumpusColumn = Column);
        (Dir = south, WumpusRow is Row + 1, WumpusColumn = Column);
        (Dir = east, WumpusRow = Row, WumpusColumn is Column + 1);
        (Dir = west, WumpusRow = Row, WumpusColumn is Column - 1)
    ),
    isWumpus(WumpusRow, WumpusColumn).
