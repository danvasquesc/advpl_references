/*/{Protheus.doc}
Função: DbDelete()
Objetivo: Marcar o registro atual de uma tabela como excluído logicamente.
Sintaxe: ALIAS->(DbDelete())
Observações:
- Realiza a exclusão lógica do registro posicionado.
- Não remove fisicamente o registro da tabela.
- Em tabelas SQL do Protheus, está relacionada ao campo D_E_L_E_T_.
- O registro deve estar corretamente posicionado.
- Utilizar RecLock() antes de realizar a exclusão.
- Utilizar MsUnlock() após finalizar a exclusão.
- A função Deleted() permite verificar se um registro está marcado como excluído.
- Registros excluídos podem ser desconsiderados através dos filtros de navegação.
- Nas consultas SQL, utilizar D_E_L_E_T_ = ' ' para selecionar registros não excluídos.
- A exclusão direta não executa necessariamente as validações e regras de negócio do ERP.
- Priorizar MVC ou MsExecAuto() para excluir registros de cadastros padrões.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Realizando a exclusão lógica de um registro
// --------------------------------------------------
User Function zDbDel01()
    Local aArea      := GetArea()
    Local aFields    := {}
    Local cAlias     := GetNextAlias()
    Local oTempTable := Nil
    Local lExcluido  := .F.

    // Define a estrutura da tabela temporária
    aAdd(aFields, {"CODIGO", "C",  6, 0})
    aAdd(aFields, {"DESCR",  "C", 50, 0})

    oTempTable := FWTemporaryTable():New(cAlias)
    oTempTable:SetFields(aFields)
    oTempTable:Create()

    cAlias := oTempTable:GetAlias()

    // Inclui um registro fictício
    If RecLock(cAlias, .T.)
        (cAlias)->CODIGO := "000001"
        (cAlias)->DESCR  := "Registro de teste"

        (cAlias)->(MsUnlock())
    EndIf

    (cAlias)->(DbGoTop())

    // Verifica se existe um registro válido posicionado
    If !(cAlias)->(EoF()) .And. !(cAlias)->(Deleted())

        If MsgYesNo("Deseja excluir o registro de teste?", "Confirmação")

            If RecLock(cAlias, .F.)

                (cAlias)->(DbDelete()) // Marca o registro como excluído

                lExcluido := (cAlias)->(Deleted())

                (cAlias)->(MsUnlock())

                If lExcluido
                    MsgInfo("Registro excluído logicamente!", "Atenção")
                Else
                    MsgAlert("Registro não marcado como excluído!", "Atenção")
                EndIf

            Else
                MsgAlert("Não foi possível bloquear o registro!", "Atenção")
            EndIf

        EndIf

    Else
        MsgAlert("Registro não encontrado!", "Atenção")
    EndIf

    oTempTable:Delete()

    RestArea(aArea)

    // Resultado esperado: Deleted() retorna .T. após a exclusão lógica do registro de teste.

Return
