/*/{Protheus.doc}
Função: DbCommitAll()
Objetivo: Efetivar as alterações pendentes nas áreas de trabalho abertas na thread atual.
Sintaxe: DbCommitAll()
Retorno: Nil.
Observações:
- Atua sobre as áreas de trabalho abertas no contexto da thread atual.
- Diferentemente de DbCommit(), não está restrita a um único alias.
- Não realiza o bloqueio de registros.
- Não substitui RecLock() e MsUnlock().
- Não garante atomicidade entre alterações de diferentes tabelas.
- Não deve ser utilizada como substituta de End Transaction.
- Pode atingir alterações pendentes de outras rotinas da mesma thread.
- Evitar chamadas indiscriminadas durante processamentos.
- Normalmente é desnecessária após a finalização das gravações com MsUnlock().
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Efetivando alterações de dois aliases
// --------------------------------------------------
User Function zDbCAll1()
    Local aArea     := GetArea()
    Local aFields   := {}
    Local cAlias01  := GetNextAlias()
    Local cAlias02  := GetNextAlias()
    Local oTemp01   := Nil
    Local oTemp02   := Nil
    Local lGravou01 := .F.
    Local lGravou02 := .F.

    // Define a estrutura das tabelas temporárias
    aAdd(aFields, {"CODIGO", "C",  6, 0})
    aAdd(aFields, {"DESCR",  "C", 50, 0})

    // Cria a primeira tabela temporária
    oTemp01 := FWTemporaryTable():New(cAlias01)
    oTemp01:SetFields(aFields)
    oTemp01:Create()

    cAlias01 := oTemp01:GetAlias()

    // Cria a segunda tabela temporária
    oTemp02 := FWTemporaryTable():New(cAlias02)
    oTemp02:SetFields(aFields)
    oTemp02:Create()

    cAlias02 := oTemp02:GetAlias()

    // Inclui um registro no primeiro alias
    If RecLock(cAlias01, .T.)
        (cAlias01)->CODIGO := "000001"
        (cAlias01)->DESCR  := "Produto de teste"

        (cAlias01)->(MsUnlock())

        lGravou01 := .T.
    EndIf

    // Inclui um registro no segundo alias
    If RecLock(cAlias02, .T.)
        (cAlias02)->CODIGO := "000002"
        (cAlias02)->DESCR  := "Cliente de teste"

        (cAlias02)->(MsUnlock())

        lGravou02 := .T.
    EndIf

    If lGravou01 .And. lGravou02

        DbCommitAll() // Solicita a efetivação das alterações pendentes da thread

        (cAlias01)->(DbGoTop())
        (cAlias02)->(DbGoTop())

        If !(cAlias01)->(EoF()) .And. !(cAlias02)->(EoF())
            MsgInfo("Alias 1: " + AllTrim((cAlias01)->DESCR) + CRLF + ;
                    "Alias 2: " + AllTrim((cAlias02)->DESCR), "Atenção")
        EndIf

    Else
        MsgAlert("Não foi possível incluir todos os registros!", "Atenção")
    EndIf

    oTemp02:Delete()
    oTemp01:Delete()

    RestArea(aArea)

    // Resultado esperado: Registros fictícios disponíveis nos dois aliases de teste.

Return
