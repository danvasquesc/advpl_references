/*/{Protheus.doc}
Comando: Count To
Objetivo: Contabilizar os registros disponíveis na área de trabalho atual.
Sintaxe: Count To nTotal [FOR Condicao]
Parâmetros:
- nTotal: Variável numérica que receberá a quantidade de registros.
- FOR: Condição utilizada para selecionar os registros que serão contabilizados (opcional).
Retorno: O resultado da contagem é atribuído à variável informada.
Observações:
- Realiza a contagem dos registros da área de trabalho selecionada.
- Pode ser utilizado em tabelas físicas e aliases de consultas SQL.
- Considera os filtros e o escopo aplicáveis à navegação.
- Após a contagem, o posicionamento pode estar no final dos registros.
- Utilizar DbGoTop() ou restaurar a área quando necessário.
- Diferentemente de RecCount(), realiza a contagem através da navegação dos registros.
- Para grandes volumes de dados, preferir uma consulta SQL com COUNT(*).
- Em aliases de consultas SQL, DbGoTop() pode ocasionar a reexecução da consulta.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Contando os registros de uma tabela
// --------------------------------------------------
User Function zCount01()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local nTotal   := 0

    DbSelectArea("SB1")

    Count To nTotal // Contabiliza os registros disponíveis

    MsgInfo("Total de registros: " + cValToChar(nTotal), "Atenção")

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Quantidade de registros disponíveis na tabela SB1.

Return

// --------------------------------------------------
// Exemplo 2: Contando registros com uma condição
// --------------------------------------------------
User Function zCount02()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cFilial  := FWxFilial("SB1")
    Local nTotal   := 0

    DbSelectArea("SB1")

    Count To nTotal FOR B1_FILIAL == cFilial .And. !Deleted()

    MsgInfo("Total de registros da filial: " + cValToChar(nTotal), "Atenção")

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Quantidade de registros não excluídos da filial, considerando os filtros ativos.

Return

// --------------------------------------------------
// Exemplo 3: Contando os registros de uma consulta SQL
// --------------------------------------------------
User Function zCount03()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local cQry   := ""
    Local nTotal := 0

    cQry := " SELECT A1_COD, A1_LOJA "
    cQry += " FROM " + RetSQLName("SA1")
    cQry += " WHERE A1_FILIAL = '" + FWxFilial("SA1") + "' "
    cQry += " AND D_E_L_E_T_ = ' ' "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAlias, .T., .T.)

    DbSelectArea(cAlias)

    Count To nTotal

    MsgInfo("Total de registros na consulta: " + cValToChar(nTotal), "Atenção")

    (cAlias)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Quantidade de registros retornados pela consulta SQL.

Return
