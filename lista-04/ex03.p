DEF VAR cPalavra AS CHAR NO-UNDO.

UPDATE cPalavra.

FUNCTION fnIsPalindromo RETURNS LOG
    (INPUT cPalavra AS CHAR)
    :
    DEF VAR iRight AS INT NO-UNDO.
    DEF VAR iLeft AS INT NO-UNDO.
    
    ASSIGN 
        iRight = 1
        iLeft = LENGTH(cPalavra)
        .
    
    DO WHILE iRight < iLeft:
        IF SUBSTRING(cPalavra, iRight, 1) =  SUBSTRING(cPalavra, iLeft, 1) THEN DO: 
            ASSIGN 
                iRight = iRight + 1
                iLeft = iLeft - 1
                .
        END.
        ELSE DO:
            RETURN NO.
        END.
    END.

    RETURN YES.

END FUNCTION.

IF fnIsPalindromo(cPalavra) THEN DO:
    MESSAGE SUBSTITUTE("&1 ‚ pal¡ndromo", cPalavra).    
END.
ELSE DO:
    MESSAGE SUBSTITUTE("&1 nÆo ‚ pal¡ndromo", cPalavra).  
END.
