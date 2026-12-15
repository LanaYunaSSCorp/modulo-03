DEF VAR iNums AS INT EXTENT 20 NO-UNDO.
DEF VAR cNums AS CHAR NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].    
    
    IF iCont >= 10 THEN DO:
        ASSIGN cNums = SUBSTITUTE("&1,&2", cNums, iNums[iCont]).    
    END.
END.

MESSAGE cNums.
