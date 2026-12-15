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
    
DEF VAR iCont AS INT NO-UNDO.
DEF VAR cCliente AS CHAR NO-UNDO.
DEF VAR cDescricao AS CHAR NO-UNDO.
DEF VAR dValor AS DEC NO-UNDO.
DEF VAR iQtd AS INT NO-UNDO.

DEF VAR dValorTotal AS DEC NO-UNDO.
DEF VAR dValorParcial AS DEC NO-UNDO.
DEF VAR dValorConsulta AS DEC NO-UNDO.
DEF VAR iQuantConsulta AS INT NO-UNDO.

UPDATE cCliente.

CREATE tt-carrinho. ASSIGN
    tt-carrinho.id-carrinho = 1
    tt-carrinho.cliente = cCliente
    .
    
    
DO iCont = 1 TO 5
    :
    
    UPDATE  
        cDescricao
        dValor
        iQtd
        .
        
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
        
    ASSIGN dValorConsulta = 
        FIND FIRST tt-item EXCLUSIVE-LOCK
            WHERE tt-item.id-item = iCont
            .
            
    ASSIGN iQuantConsulta = 
        FIND FIRST tt-lista EXCLUSIVE-LOCK
            WHERE tt-lista.id-item = dValorConsulta.id-item
        .
                                           
        
    ASSIGN 
        dValorParcial = dValorConsulta * iQuantConsulta
        dValorTotal = dValorTotal + dValorParcial
        .
    
END.
