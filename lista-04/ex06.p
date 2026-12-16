DEF VAR iNums AS INT EXTENT 20 NO-UNDO.
DEF VAR iMenor AS INT NO-UNDO.
DEF VAR iPosicao AS INT NO-UNDO.
DEF VAR iCont AS INT NO-UNDO.

ASSIGN iMenor = 9999999.

DO iCont = 1 TO EXTENT(iNums):
    UPDATE iNums[iCont].
    IF iNums[iCont] < iMenor THEN DO:
        ASSIGN iMenor = iNums[iCont].  
        ASSIGN iPosicao = iCont.
    END.   
END.

MESSAGE SUBSTITUTE("Menor num: &1 na posi‡Æo &2", iMenor, iPosicao).
