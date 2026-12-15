// EX 6
FIND FIRST grup-estoque NO-LOCK
    WHERE grup-estoque.ge-codigo = 20 // exibir grup de estoque 20
    NO-ERROR.
IF AVAIL grup-estoque THEN DO:
    MESSAGE grup-estoque.descricao
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.    
END.

// EX 7

FIND LAST grup-estoque NO-LOCK 
    NO-ERROR.
IF AVAIL grup-estoque THEN DO:
    MESSAGE grup-estoque.descricao
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK. 
END.

// EX 8

FIND FIRST grup-estoque NO-LOCK
    WHERE grup-estoque.ge-codigo > 45
    NO-ERROR.
IF AVAIL grup-estoque THEN DO:
    MESSAGE grup-estoque.descricao
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK. 
END.

// EX 9

FOR EACH grup-estoque NO-LOCK // listar todos
    WHERE grup-estoque.ge-codigo > 50
    AND grup-estoque.ge-codigo < 60
    :
    MESSAGE grup-estoque.descricao
        VIEW-AS ALERT-BOX INFORMATION BUTTONS OK. 
END.
