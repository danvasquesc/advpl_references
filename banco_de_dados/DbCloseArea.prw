/*/{Protheus.doc}
Função: DbCloseArea()
Objetivo: Fechar uma área de trabalho associada a uma tabela ou consulta SQL.
Sintaxe: ALIAS->(DbCloseArea())
Parâmetros: Não possui.
Retorno: Não possui.
Observações:
- Fecha a área de trabalho correspondente ao alias informado.
- Libera os recursos associados à área de trabalho.
- Pode ser utilizada em tabelas físicas e aliases de consultas SQL.
- Após o fechamento, não é possível acessar os campos através daquele alias.
- Utilizar Select(cAlias) > 0 para verificar se o alias está aberto.
- Não exclui fisicamente a tabela ou arquivo correspondente.
- Sempre fechar os aliases auxiliares criados pela própria rotina.
- Evitar fechar aliases padrões utilizados por outras rotinas do Protheus.
- Não utilizar RestArea() para restaurar um alias que foi fechado.
- Para tabelas criadas por FWTemporaryTable(), utilizar o método Delete() ao finalizar.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Abrindo e fechando uma tabela
// --------------------------------------------------
User Function zDbCls01()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()

    // Abre a tabela de produtos em uma área auxiliar, somente para leitura
    DbUseArea(.T., "TOPCONN", RetSQLName("SB1"), cAlias, .T., .T.)

    If Select(cAlias) > 0

        ConOut("Alias aberto: " + cAlias)

        (cAlias)->(DbCloseArea()) // Fecha a área auxiliar

    EndIf

    If Select(cAlias) == 0
        MsgInfo("Alias fechado com sucesso!", "Atenção")
    EndIf

    RestArea(aArea)

    // Resultado esperado: Área auxiliar fechada, sem fechar o alias padrão SB1.

Return

// --------------------------------------------------
// Exemplo 2: Fechando uma consulta SQL
// --------------------------------------------------
User Function zDbCls02()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local cQry   := ""

    cQry := " SELECT A1_COD, A1_NOME "
    cQry += " FROM " + RetSQLName("SA1")
    cQry += " WHERE A1_FILIAL = '" + FWxFilial("SA1") + "' "
    cQry += " AND D_E_L_E_T_ = ' ' "

    cQry := ChangeQuery(cQry)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQry), cAlias, .T., .T.)

    If Select(cAlias) > 0

        If !(cAlias)->(EoF())
            ConOut("Cliente: " + AllTrim((cAlias)->A1_NOME))
        EndIf

        (cAlias)->(DbCloseArea()) // Fecha o alias da consulta

    EndIf

    RestArea(aArea)

    // Resultado esperado: Consulta executada e alias fechado após sua utilização.

Return
