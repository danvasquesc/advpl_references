/*/{Protheus.doc}
Função: IndexKey()
Objetivo: Obter a expressão da chave de um índice da tabela.
Sintaxe: ALIAS->(IndexKey(nOrdem))
Parâmetros:
- nOrdem: Número da ordem de índice desejada (opcional).
Retorno: Expressão da chave do índice em formato caractere.
Observações:
- Quando nOrdem é omitido ou igual a 0, consulta o índice atual.
- Retorna uma string vazia quando não existe a ordem solicitada.
- Não retorna o valor da chave do registro posicionado.
- IndexOrd() retorna o número da ordem de índice.
- IndexKey() retorna a expressão da chave do índice.
- Pode ser utilizada com SqlOrder() para construir uma ordenação SQL compatível.
- Nem toda expressão ADVPL de índice pode ser convertida diretamente para SQL.
- Os índices podem variar conforme o dicionário de dados do ambiente.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando a expressão do índice atual
// --------------------------------------------------
User Function zIdxKy01()
    Local nIndice := SA1->(IndexOrd())
    Local cIndice := SA1->(IndexKey())

    MsgInfo(cValToChar(nIndice) + ": " + cIndice, "Atenção")

    // Resultado esperado: Exemplo de retorno: 1: A1_FILIAL+A1_COD+A1_LOJA.

Return

// --------------------------------------------------
// Exemplo 2: Consultando uma ordem de índice específica
// --------------------------------------------------
User Function zIdxKy02()
    Local cIndice := ""

    cIndice := SA1->(IndexKey(1)) // Obtém a expressão do primeiro índice

    If !Empty(cIndice)
        MsgInfo("Expressão do índice: " + cIndice, "Atenção")
    Else
        MsgAlert("Índice não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Expressão da chave do primeiro índice da SA1.

Return

// --------------------------------------------------
// Exemplo 3: Montando uma consulta SQL com SqlOrder()
// --------------------------------------------------
User Function zIdxKy03()
    Local cQuery  := ""
    Local cIndice := SB1->(IndexKey(2))

    If !Empty(cIndice)
        cQuery := " SELECT B1_COD, B1_DESC "
        cQuery += " FROM " + RetSQLName("SB1")
        cQuery += " WHERE B1_FILIAL = '" + FWxFilial("SB1") + "' "
        cQuery += " AND D_E_L_E_T_ = ' ' "
        cQuery += " ORDER BY " + SqlOrder(cIndice)

        ConOut(cQuery)
    Else
        MsgAlert("Índice não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Consulta SQL montada com a ordenação correspondente ao índice, quando a expressão for compatível.

Return
