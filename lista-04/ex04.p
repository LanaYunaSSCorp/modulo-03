DEF VAR iNums AS INT EXTENT 5 NO-UNDO.
DEF VAR iMaior1 AS INT NO-UNDO.
DEF VAR iMaior2 AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

ASSIGN iMaior1 = -99999.
ASSIGN iMaior2 = -99999.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
    
    IF iNums[iCont] > iMaior1 THEN DO:
        ASSIGN iMaior2 = iMaior1.
        ASSIGN iMaior1 = iNums[iCont].  
    END.
    ELSE IF iNums[iCont] > iMaior2 THEN DO:
        ASSIGN iMaior2 = iNums[iCont].
    END.
    
END.

MESSAGE SUBSTITUTE("Primeiro maior: &1. Segundo maior: &2", iMaior1, iMaior2).
