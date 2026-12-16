DEF VAR iN1 AS INT EXTENT 10 NO-UNDO.
DEF VAR iN2 AS INT EXTENT 10 NO-UNDO.
DEF VAR iN3 AS INT EXTENT 10 NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

DEF VAR iRight AS INT NO-UNDO.
DEF VAR iLeft AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iN1):
    UPDATE iN1[iCont].
    UPDATE iN2[iCont].
END.


ASSIGN 
    iRight = 1
    iLeft = EXTENT(iN1).

DO iCont = 1 TO EXTENT(iN3):

    ASSIGN  iN3[iCont] = iN1[iRight] + iN2[iLeft].
    
    ASSIGN 
        iRight = iRight + 1
        iLeft = iLeft - 1
        .
    
END.


// para verificar os elementos de iN3
DO iCont = 1 TO EXTENT(iN3):
    MESSAGE iN3[iCont].
END.

