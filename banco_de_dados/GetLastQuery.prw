/*/{Protheus.doc}
Função: GetLastQuery()
Objetivo: Obter informações sobre a última consulta executada através de Embedded SQL.
Sintaxe: GetLastQuery()
Retorno: Array contendo cinco elementos.
- [1]: Alias utilizado na abertura do cursor.
- [2]: String SQL executada.
- [3]: Array contendo os campos com critérios de conversão.
- [4]: Indicador lógico de que ChangeQuery() não foi utilizada.
- [5]: Tempo utilizado para abertura do cursor, em segundos.
Observações:
- Utilizada em consultas realizadas através de BeginSql e EndSql.
- Facilita a depuração de consultas Embedded SQL.
- Permite obter a consulta SQL após a substituição das expressões do Embedded SQL.
- Recomenda-se capturar o retorno imediatamente após EndSql.
- Uma nova consulta Embedded SQL pode substituir as informações anteriores.
- O tempo retornado não representa necessariamente todo o processamento dos registros.
- Não executa novamente a consulta.
- Não substitui o monitoramento de consultas diretamente no banco de dados.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Obtendo o alias e a consulta executada
// --------------------------------------------------
User Function zLstQry1()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local aDados := {}
    Local cMsg   := ""

    BeginSql Alias cAlias
        SELECT
            BM_GRUPO,
            BM_DESC
        FROM
            %table:SBM% SBM
        WHERE
            BM_FILIAL = %xFilial:SBM%
            AND SBM.%notDel%
    EndSql

    aDados := GetLastQuery() // Obtém as informações da última consulta

    (cAlias)->(DbCloseArea())

    If Len(aDados) >= 2

        cMsg := "Alias: " + aDados[1] + CRLF + CRLF
        cMsg += "Consulta SQL:" + CRLF + aDados[2]

        MsgInfo(cMsg, "Atenção")

    EndIf

    RestArea(aArea)

    // Resultado esperado: Exibe o alias e a consulta SQL executada.

Return

// --------------------------------------------------
// Exemplo 2: Obtendo informações adicionais da consulta
// --------------------------------------------------
User Function zLstQry2()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local aDados := {}

    BeginSql Alias cAlias
        SELECT
            B1_COD,
            B1_DESC
        FROM
            %table:SB1% SB1
        WHERE
            B1_FILIAL = %xFilial:SB1%
            AND SB1.%notDel%
    EndSql

    aDados := GetLastQuery()

    If Len(aDados) >= 5

        ConOut("Alias: " + aDados[1])
        ConOut("Consulta SQL: " + aDados[2])

        VarInfo("Campos com conversão", aDados[3])

        ConOut("Sem ChangeQuery: " + cValToChar(aDados[4]))
        ConOut("Tempo de abertura: " + cValToChar(aDados[5]) + " segundos")

    EndIf

    (cAlias)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Exibe no console as cinco informações retornadas pela função.

Return
