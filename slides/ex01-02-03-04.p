// EX 1

DEF TEMP-TABLE tt-veiculo NO-UNDO
    FIELD codigo AS INT
    FIELD placa AS CHAR
    FIELD modelo AS CHAR
    FIELD marca AS CHAR
    FIELD cor AS CHAR
    FIELD ano AS INT
    INDEX idx-codigo IS PRIMARY UNIQUE codigo
    .

// EX 2

CREATE tt-veiculo. ASSIGN
    tt-veiculo.codigo = 1
    tt-veiculo.placa = "ABC6800" 
    tt-veiculo.modelo = "Renegade"
    tt-veiculo.marca = "Jeep"
    tt-veiculo.cor = "Preto"
    tt-veiculo.ano = 2009
    .
    
CREATE tt-veiculo. ASSIGN
    tt-veiculo.codigo = 2
    tt-veiculo.placa = "ABD6800" 
    tt-veiculo.modelo = "Linea"
    tt-veiculo.marca = "Fiat"
    tt-veiculo.cor = "Preto"
    tt-veiculo.ano = 2008
    .
    
CREATE tt-veiculo. ASSIGN
    tt-veiculo.codigo = 3
    tt-veiculo.placa = "LBD6000" 
    tt-veiculo.modelo = "Corolla"
    tt-veiculo.marca = "Toyota"
    tt-veiculo.cor = "Cinza"
    tt-veiculo.ano = 2020
    .
    
CREATE tt-veiculo. ASSIGN
    tt-veiculo.codigo = 4
    tt-veiculo.placa = "ACD6200" 
    tt-veiculo.modelo = "Mobi"
    tt-veiculo.marca = "Fiat"
    tt-veiculo.cor = "Cinza"
    tt-veiculo.ano = 2020
    .

// EX 3

FOR EACH tt-veiculo EXCLUSIVE-LOCK
    :
    ASSIGN tt-veiculo.cor = "Azul".
    MESSAGE tt-veiculo.cor.
                                                 
END. 

// EX 4

FOR EACH tt-veiculo EXCLUSIVE-LOCK
    WHERE tt-veiculo.ano < 2010
    :
    MESSAGE SUBSTITUTE("Ve¡culo do c¢digo &1 apagado", tt-veiculo.codigo).
    DELETE tt-veiculo.
END.
