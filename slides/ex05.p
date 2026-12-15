DEF TEMP-TABLE tt-carrinho NO-UNDO
    FIELD id-carrinho AS INT
    FIELD cliente AS CHAR
    INDEX idx-id IS PRIMARY UNIQUE id-carrinho
    .
    
    
DEF TEMP-TABLE tt-item NO-UNDO
    FIELD id-item AS INT
    FIELD descricao AS CHAR
    FIELD valor AS DEC
    INDEX idx-id IS PRIMARY UNIQUE id-item
    .

DEF TEMP-TABLE tt-lista NO-UNDO
    FIELD id-lista AS INT
    FIELD id-item AS INT
    FIELD quantidade AS INT
    INDEX idx-id IS PRIMARY UNIQUE id-lista
    .
    
DEF VAR cCliente AS CHAR NO-UNDO.
DEF VAR cDescricao AS CHAR NO-UNDO.
DEF VAR dValor AS DEC NO-UNDO.

DEF VAR iCont AS INT NO-UNDO.
DEF VAR iQtd AS INT NO-UNDO.
DEF VAR dSubtotal AS DEC NO-UNDO.
DEF VAR dTotal AS DEC NO-UNDO.

UPDATE cCliente.

CREATE tt-carrinho. ASSIGN
    tt-carrinho.id-carrinho = 1
    tt-carrinho.cliente = cCliente
    .
    
    
DO iCont = 1 TO 5
    :
    
    UPDATE cDescricao.
    UPDATE dValor.
    UPDATE iQtd.
        
    CREATE tt-item. ASSIGN 
        tt-item.id-item = iCont
        tt-item.descricao = cDescricao
        tt-item.valor = dValor
        .
        
    CREATE tt-lista. ASSIGN
        tt-lista.id-lista = iCont
        tt-lista.id-item = tt-item.id-item
        tt-lista.quantidade = iQtd
        .        
    
END.

FOR EACH tt-item NO-LOCK
    WHERE tt-item.id-item = tt-lista.id-item
    :
    ASSIGN dSubtotal = tt-item.valor * tt-lista.quantidade. 
    ASSIGN dTotal = dTotal + dSubtotal.    
    
    MESSAGE dSubTotal.
    MESSAGE dTotal.
END.

MESSAGE SUBSTITUTE("Valor total: &1", dTotal).
