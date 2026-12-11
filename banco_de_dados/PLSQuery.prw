/*/{Protheus.doc}
Função: PLSQuery()
Objetivo: Executar uma consulta SQL e disponibilizar seu resultado através de um alias.
Sintaxe: PLSQuery(cQuery, cAlias)
Parâmetros:
- cQuery: String contendo a consulta SQL.
- cAlias: Alias utilizado para acessar o resultado da consulta.
Observações:
- Função interna originalmente relacionada ao módulo PLS.
- Não possui suporte oficial para utilização em customizações.
- Pode apresentar alterações de comportamento entre releases.
- Recomenda-se utilizar TCQuery(), TCGenQry() ou Embedded SQL em novas customizações.
- Utilizar ChangeQuery() para adequar a consulta ao banco utilizado.
- Utilizar RetSQLName() para obter os nomes físicos das tabelas.
- Utilizar FWxFilial() para respeitar o compartilhamento das tabelas.
- Considerar sempre o campo D_E_L_E_T_ nas consultas.
- Utilizar GetNextAlias() para gerar um alias auxiliar.
- Utilizar TCSetField() quando necessário para ajustar os tipos retornados.
- Fechar o alias da consulta após finalizar o processamento.
- O relacionamento com a SB2 pode retornar mais de uma linha por item quando existem vários armazéns.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo legado: Executando uma consulta com PLSQuery()
// --------------------------------------------------
// PLSQuery(cQuery, cAlias): A chamada foi mantida comentada por se tratar de uma função interna.

// --------------------------------------------------
// Exemplo 1: Consultando pedidos de compra com TCGenQry()
// --------------------------------------------------
User Function zPlsQry1()
    Local aArea     := GetArea()
    Local cAliasQry := GetNextAlias()
    Local cPedido   := ""
    Local cQry      := ""

    // Considera que a SC7 está aberta e posicionada no pedido desejado
    If SC7->(EoF()) .Or. SC7->(BoF()) .Or. SC7->(Deleted())
        MsgAlert("Pedido de compra não localizado.", "Atenção")
        RestArea(aArea)

        Return
    EndIf

    cPedido := StrTran(SC7->C7_NUM, "'", "''")

    // Monta a consulta SQL
    cQry := " SELECT " + CRLF
    cQry += "     SC7.C7_ITEM, " + CRLF
    cQry += "     SC7.C7_PRODUTO, " + CRLF
    cQry += "     SB1.B1_DESC, " + CRLF
    cQry += "     SA5.A5_CODPRF, " + CRLF
    cQry += "     SC7.C7_QUANT, " + CRLF
    cQry += "     SC7.C7_PRECO, " + CRLF
    cQry += "     SC7.C7_IPI, " + CRLF
    cQry += "     SC7.C7_TOTAL, " + CRLF
    cQry += "     SB1.B1_POSIPI, " + CRLF
    cQry += "     SB2.B2_LOCAL, " + CRLF
    cQry += "     SB2.B2_QPEDVEN, " + CRLF
    cQry += "     SB2.B2_RESERVA " + CRLF

    cQry += " FROM " + RetSQLName("SC7") + " SC7 " + CRLF

    cQry += " INNER JOIN " + RetSQLName("SB1") + " SB1 ON ( " + CRLF
    cQry += "     SB1.B1_FILIAL = '" + FWxFilial("SB1") + "' " + CRLF
    cQry += "     AND SB1.B1_COD = SC7.C7_PRODUTO " + CRLF
    cQry += "     AND SB1.D_E_L_E_T_ = ' ' ) " + CRLF

    cQry += " LEFT JOIN " + RetSQLName("SB2") + " SB2 ON ( " + CRLF
    cQry += "     SB2.B2_FILIAL = '" + FWxFilial("SB2") + "' " + CRLF
    cQry += "     AND SB2.B2_COD = SC7.C7_PRODUTO " + CRLF
    cQry += "     AND SB2.B2_LOCAL IN ('01', '05') " + CRLF
    cQry += "     AND SB2.D_E_L_E_T_ = ' ' ) " + CRLF

    cQry += " LEFT JOIN " + RetSQLName("SA5") + " SA5 ON ( " + CRLF
    cQry += "     SA5.A5_FILIAL = '" + FWxFilial("SA5") + "' " + CRLF
    cQry += "     AND SA5.A5_PRODUTO = SC7.C7_PRODUTO " + CRLF
    cQry += "     AND SA5.A5_FORNECE = SC7.C7_FORNECE " + CRLF
    cQry += "     AND SA5.A5_LOJA = SC7.C7_LOJA " + CRLF
    cQry += "     AND SA5.D_E_L_E_T_ = ' ' ) " + CRLF

    cQry += " WHERE SC7.C7_FILIAL = '" + FWxFilial("SC7") + "' " + CRLF
    cQry += "     AND SC7.C7_NUM = '" + cPedido + "' " + CRLF
    cQry += "     AND SC7.D_E_L_E_T_ = ' ' " + CRLF

    cQry += " ORDER BY SC7.C7_ITEM, SB2.B2_LOCAL "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAliasQry, .T., .T.) // Executa a consulta utilizando uma função documentada

    // Percorre o resultado da consulta
    While !(cAliasQry)->(EoF())

        ConOut("Item: " + AllTrim((cAliasQry)->C7_ITEM) + " - Produto: " + AllTrim((cAliasQry)->C7_PRODUTO) + " - Descrição: " + AllTrim((cAliasQry)->B1_DESC))

        (cAliasQry)->(DbSkip())

    EndDo

    (cAliasQry)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Exibe os produtos do pedido de compra no console.

Return

// --------------------------------------------------
// Exemplo 2: Executando uma consulta SQL simples
// --------------------------------------------------
User Function zPlsQry2()
    Local aArea     := GetArea()
    Local cAliasQry := GetNextAlias()
    Local cQry      := ""

    cQry := " SELECT B1_COD, B1_DESC "
    cQry += " FROM " + RetSQLName("SB1")
    cQry += " WHERE B1_FILIAL = '" + FWxFilial("SB1") + "' "
    cQry += " AND D_E_L_E_T_ = ' ' "
    cQry += " ORDER BY B1_COD "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAliasQry, .T., .T.)

    If !(cAliasQry)->(EoF())
        MsgInfo("Código: " + AllTrim((cAliasQry)->B1_COD) + CRLF + ;
                "Descrição: " + AllTrim((cAliasQry)->B1_DESC), "Atenção")
    Else
        MsgAlert("Nenhum produto encontrado.", "Atenção")
    EndIf

    (cAliasQry)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Exibe o primeiro produto retornado pela consulta SQL.

Return
