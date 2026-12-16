DEF VAR iNums AS INT EXTENT 10 NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR iCont2 AS INT NO-UNDO.
DEF VAR iQtd AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
END.

FUNCTION fnContarOcorrencias RETURNS CHAR
    (INPUT iNums AS INT EXTENT)
    :
    
    DO iCont = 1 TO EXTENT(iNums):
    
        IF iNums[iCont] = -999 THEN NEXT.
        
        ASSIGN iQtd = 1.
        
        DO iCont2 = iCont + 1 TO EXTENT(iNums):
            IF iNums[iCont] = iNums[iCont2] THEN DO:
                ASSIGN iQtd = iQtd + 1.
                ASSIGN iNums[iCont2] = -999.
            END.
        END.
     
        MESSAGE SUBSTITUTE("&1 tem &2 ocorrencias", iNums[iCont], iQtd).
    
    END.

END FUNCTION.

fnContarOcorrencias(iNums).


