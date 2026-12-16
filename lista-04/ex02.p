DEF VAR iNums AS INT EXTENT 20 NO-UNDO.
DEF VAR cNums AS CHAR NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].    
END.

DO iCont = 10 TO EXTENT(iNums):
    MESSAGE iNums[iCont].
END.

MESSAGE cNums.
