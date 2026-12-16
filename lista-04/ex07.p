DEF VAR iNums AS INT EXTENT 50 NO-UNDO.
DEF VAR lTrocou AS LOG NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.
DEF VAR iElemento AS INT NO-UNDO.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
END.

FUNCTION fnBubbleSort RETURNS INT EXTENT
    (INPUT iNums AS INT EXTENT)
    :
    
    ASSIGN lTrocou = YES.
    
    DO WHILE lTrocou:
        ASSIGN lTrocou = NO.
        
        DO iCont = 1 TO EXTENT(iNums) - 1:
                
            IF iNums[iCont] > iNums[iCont + 1] THEN DO:

                ASSIGN 
                    iElemento = iNums[iCont]
                    iNums[iCont] = iNums[iCont + 1]
                    iNums[iCont + 1] = iElemento
                    lTrocou = YES
                    .
            END.
        
        END.
        
    END.
    
    RETURN iNums.
    
    
END FUNCTION.

ASSIGN iNums = fnBubbleSort(iNums).

// exibir os resultados ordenados
DO iCont = 1 TO EXTENT(iNums):
    MESSAGE iNums[iCont]
        VIEW-AS ALERT-BOX BUTTONS OK.
END.
