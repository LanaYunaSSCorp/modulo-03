DEF VAR iNums AS INT EXTENT 30 NO-UNDO.
DEF VAR iSoma AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
    ASSIGN iSoma = iSoma + iNums[iCont].
END.

MESSAGE iSoma.
