 // EX 10
 
OUTPUT TO VALUE(SESSION:TEMP-DIR + "emitente.csv") NO-CONVERT.

FOR EACH emitente NO-LOCK
    WHERE emitente.cod-emitente > 2000
    AND emitente.cod-emitente < 3000
    :
    EXPORT DELIMITER ";"
        emitente.cod-emitente
        emitente.nome-abrev.    
END.

OUTPUT CLOSE.
 
 // EX 11  
 
OUTPUT TO VALUE(SESSION:TEMP-DIR + "grup-estoque.csv") NO-CONVERT.

FOR EACH grup-estoque NO-LOCK
    WHERE grup-estoque.tipo-ge = 11
    :
    EXPORT DELIMITER ";"
        grup-estoque.ge-codigo
        grup-estoque.descricao
        grup-estoque.tipo-ge.
END.

OUTPUT CLOSE.
