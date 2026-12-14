/*/{Protheus.doc}
Função: DbCommit()
Objetivo: Efetivar as alterações pendentes na área de trabalho informada.
Sintaxe: ALIAS->(DbCommit())
Retorno: Nil.
Observações:
- Solicita a efetivação das alterações pendentes na área de trabalho.
- Atua sobre o alias informado ou sobre a área de trabalho atual.
- Não realiza o bloqueio de registros.
- Não substitui RecLock() e MsUnlock().
- Operações de navegação e desbloqueio também podem efetivar alterações pendentes.
- Sua utilização após MsUnlock() normalmente é desnecessária.
- Não utilizar como substituta de End Transaction.
- Evitar sua utilização dentro de blocos de transações customizadas.
- O comportamento pode variar conforme o RDD e o contexto da operação.
- O retorno Nil não representa uma confirmação de sucesso da gravação.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Efetivando alterações de um alias
// --------------------------------------------------
User Function zDbCmt01()
    Local aArea      := GetArea()
    Local aFields    := {}
    Local cAlias     := GetNextAlias()
    Local oTempTable := Nil

    // Define os campos da tabela temporária
    aAdd(aFields, {"CODIGO", "C",  6, 0})
    aAdd(aFields, {"DESCR",  "C", 50, 0})

    oTempTable := FWTemporaryTable():New(cAlias)
    oTempTable:SetFields(aFields)
    oTempTable:Create()

    cAlias := oTempTable:GetAlias()

    If RecLock(cAlias, .T.)
        (cAlias)->CODIGO := "000001"
        (cAlias)->DESCR  := "Produto de teste"

        (cAlias)->(MsUnlock())

        (cAlias)->(DbCommit()) // Chamada explícita para demonstrar a utilização da função

        (cAlias)->(DbGoTop())

        If !(cAlias)->(EoF())
            MsgInfo("Descrição: " + AllTrim((cAlias)->DESCR), "Atenção")
        EndIf

    Else
        MsgAlert("Não foi possível bloquear o registro!", "Atenção")
    EndIf

    oTempTable:Delete()

    RestArea(aArea)

    // Resultado esperado: Registro de teste incluído e disponível para consulta.

Return
