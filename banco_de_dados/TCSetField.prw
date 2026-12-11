/*/{Protheus.doc}
Função: TCSetField()
Objetivo: Definir o tipo de dado e a precisão de um campo retornado por uma consulta SQL.
Sintaxe: TCSetField(cAlias, cCampo, cTipo, nTamanho, nDecimais)
Parâmetros:
- cAlias: Alias da consulta SQL.
- cCampo: Nome do campo que terá seu tipo definido.
- cTipo: Tipo de dado desejado (D = Data, N = Numérico, L = Lógico).
- nTamanho: Tamanho do campo (opcional, conforme o tipo).
- nDecimais: Quantidade de casas decimais (opcional).
Observações:
- Deve ser utilizada após a abertura do alias da consulta SQL.
- É especialmente útil para campos de data armazenados como caracteres no banco de dados.
- Permite ajustar o tamanho e a precisão de campos numéricos.
- Não altera a estrutura física da tabela no banco de dados.
- Não altera o conteúdo original dos registros.
- Após a conversão para data, permite utilizar funções como DToC(), DToS() e operações com datas.
- O campo informado deve existir no resultado da consulta.
- A conversão depende da compatibilidade do conteúdo com o tipo solicitado.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Definindo uma coluna como data
// --------------------------------------------------
User Function zTCSet01()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local cQry   := ""

    // Monta a consulta SQL
    cQry := " SELECT B1_COD, B1_DESC, B1_UCOM "
    cQry += " FROM " + RetSQLName("SB1") + " SB1 "
    cQry += " WHERE B1_FILIAL = '" + FWxFilial("SB1") + "' "
    cQry += " AND B1_UCOM <> ' ' "
    cQry += " AND B1_MSBLQL <> '1' "
    cQry += " AND SB1.D_E_L_E_T_ = ' ' "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAlias, .T., .T.)

    TCSetField(cAlias, "B1_UCOM", "D") // Define o campo como data

    If !(cAlias)->(EoF())
        MsgInfo("Produto: " + AllTrim((cAlias)->B1_COD) + CRLF + ;
                "Descrição: " + AllTrim((cAlias)->B1_DESC) + CRLF + ;
                "Última compra: " + DToC((cAlias)->B1_UCOM), "Atenção")
    Else
        MsgAlert("Nenhum produto encontrado!", "Atenção")
    EndIf

    (cAlias)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Data da última compra exibida no formato de data do ambiente.

Return

// --------------------------------------------------
// Exemplo 2: Definindo o tamanho de um campo numérico
// --------------------------------------------------
User Function zTCSet02()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local cQry   := ""

    cQry := " SELECT COUNT(*) AS TOTAL "
    cQry += " FROM " + RetSQLName("SB1")
    cQry += " WHERE B1_FILIAL = '" + FWxFilial("SB1") + "' "
    cQry += " AND D_E_L_E_T_ = ' ' "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAlias, .T., .T.)

    TCSetField(cAlias, "TOTAL", "N", 15, 0) // Define tamanho 15 e nenhuma casa decimal

    If !(cAlias)->(EoF())
        MsgInfo("Total de produtos: " + cValToChar((cAlias)->TOTAL), "Atenção")
    EndIf

    (cAlias)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Quantidade de registros não excluídos da filial, em formato numérico.

Return
