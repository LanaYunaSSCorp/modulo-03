DEF VAR iNums AS INT EXTENT 4 NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR iContReverse AS INT NO-UNDO.

ASSIGN iContReverse = EXTENT(iNums).

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
END.

DO WHILE iContReverse >= 1:
    MESSAGE iNums[iContReverse].
    ASSIGN iContReverse = iContReverse - 1.
END.
