/*/{Protheus.doc}
Função: LastRec()
Objetivo: Obter o limite físico de registros de uma área de trabalho, conforme o RDD utilizado.
Sintaxe: ALIAS->(LastRec())
Retorno: Valor numérico correspondente ao limite físico de registros informado pelo RDD.
Observações:
- É utilizada como alternativa à função legada RecCount().
- Pode considerar registros excluídos logicamente.
- Não representa necessariamente a quantidade de registros ativos.
- Em tabelas SQL, o resultado pode estar relacionado ao maior número físico de registro.
- A existência de lacunas na numeração pode impedir sua utilização como contagem exata.
- Não confundir com RecNo(), que retorna o número do registro atual.
- Não confundir com DbGoBottom(), que posiciona no último registro da navegação.
- Não utilizar para gerar códigos sequenciais.
- Para obter a quantidade de registros não excluídos, utilizar SQL com COUNT(*).
- O alias informado deve estar aberto.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Consultando o limite físico de registros
// --------------------------------------------------
User Function zLastR01()
    Local nUltimo := 0

    nUltimo := SB1->(LastRec())

    MsgInfo("LastRec da SB1: " + cValToChar(nUltimo), "Atenção")

    // Resultado esperado: Limite físico de registros da SB1 informado pelo RDD.

Return

// --------------------------------------------------
// Exemplo 2: Comparando LastRec() e RecNo()
// --------------------------------------------------
User Function zLastR02()
    Local nUltimo := 0
    Local nAtual  := 0

    nUltimo := SB1->(LastRec())

    If !SB1->(EoF()) .And. !SB1->(BoF())

        nAtual := SB1->(RecNo())

        MsgInfo("RecNo atual: " + cValToChar(nAtual) + CRLF + ;
                "LastRec: " + cValToChar(nUltimo), "Atenção")

    Else
        MsgAlert("Nenhum registro válido posicionado!", "Atenção")
    EndIf

    // Resultado esperado: Número do registro atual e limite físico de registros da tabela.

Return

// --------------------------------------------------
// Exemplo 3: Comparando LastRec() com COUNT(*)
// --------------------------------------------------
User Function zLastR03()
    Local aArea   := GetArea()
    Local cAlias  := GetNextAlias()
    Local cQuery  := ""
    Local nUltimo := SB1->(LastRec())
    Local nTotal  := 0

    cQuery := " SELECT COUNT(*) AS TOTAL " + CRLF
    cQuery += " FROM " + RetSQLName("SB1") + " SB1 " + CRLF
    cQuery += " WHERE D_E_L_E_T_ = ' ' "

    cQuery := ChangeQuery(cQuery)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQuery), cAlias, .T., .T.)

    If !(cAlias)->(EoF())
        nTotal := (cAlias)->TOTAL
    EndIf

    (cAlias)->(DbCloseArea())

    MsgInfo("LastRec: " + cValToChar(nUltimo) + CRLF + ;
            "Registros não excluídos: " + cValToChar(nTotal), "Atenção")

    RestArea(aArea)

    // Resultado esperado: Comparação entre o limite físico e a quantidade de registros não excluídos da tabela.

Return
