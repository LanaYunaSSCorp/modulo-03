DEF VAR iNums AS INT EXTENT 10 NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
END.

FUNCTION fnMaiorDiferenca RETURNS INT 
    (INPUT iNums AS INT EXTENT)
    :
    
    DEF VAR iDiferenca AS INT NO-UNDO.
    ASSIGN iDiferenca = -9999.
    
    DO iCont = 1 TO EXTENT(iNums) - 1:
        IF iNums[iCont + 1] - iNums[iCont] > iDiferenca THEN DO:
            ASSIGN iDiferenca = iNums[iCont + 1] - iNums[iCont].     
        END.        
    END.
    
    RETURN iDiferenca.

END FUNCTION.

MESSAGE fnMaiorDiferenca(iNums).
