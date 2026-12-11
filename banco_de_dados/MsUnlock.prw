/*/{Protheus.doc}
Função: MsUnlock()
Objetivo: Finalizar a manipulação de um registro bloqueado por RecLock().
Sintaxe: ALIAS->(MsUnlock())
Observações:
- Deve ser utilizada em conjunto com RecLock().
- Finaliza a operação de inclusão, alteração ou exclusão.
- Deve ser chamada após preencher todos os campos necessários.
- Sempre utilizar o alias correspondente ao registro manipulado.
- Não utilizar quando RecLock() não conseguir obter o bloqueio.
- Não substitui o controle de transações do Protheus.
- Dentro de uma transação, a liberação efetiva pode depender da finalização da transação.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Liberando um registro após inclusão
// --------------------------------------------------
User Function zMsUnl01()
    Local aArea    := GetArea()
    Local aAreaZZZ := ZZZ->(GetArea())

    DbSelectArea("ZZZ")

    If RecLock("ZZZ", .T.)
        ZZZ->ZZZ_FILIAL := FWxFilial("ZZZ")
        ZZZ->ZZZ_CAMP01 := "AAA"
        ZZZ->ZZZ_CAMP02 := "BBB"
        ZZZ->ZZZ_CAMP03 := "CCC"
        ZZZ->ZZZ_CAMP04 := "DDD"

        ZZZ->(MsUnlock()) // Finaliza a inclusão e libera o registro
    Else
        MsgStop("Não foi possível incluir o registro.", "Atenção")
    EndIf

    RestArea(aAreaZZZ)
    RestArea(aArea)

    // Resultado esperado: Registro incluído e liberado, caso a inclusão seja bem-sucedida.

Return

// --------------------------------------------------
// Exemplo 2: Liberando um registro após alteração
// --------------------------------------------------
User Function zMsUnl02()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cCodProd := "COD_AAA"

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código

    If SB1->(DbSeek(FWxFilial("SB1") + cCodProd))

        If AllTrim(SB1->B1_COD) == cCodProd .And. !SB1->(Deleted())

            If RecLock("SB1", .F.)
                SB1->B1_X_CAMPO := "AAA"

                SB1->(MsUnlock()) // Finaliza a alteração e libera o registro
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        EndIf

    Else
        MsgAlert("Produto não encontrado.", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Registro alterado e liberado, caso a alteração seja bem-sucedida.

Return

// --------------------------------------------------
// Exemplo 3: Liberando um registro após exclusão
// --------------------------------------------------
User Function zMsUnl03()
    Local aArea    := GetArea()
    Local aAreaZZZ := ZZZ->(GetArea())

    DbSelectArea("ZZZ")

    // Considera que a tabela já está posicionada no registro que deverá ser excluído
    If !ZZZ->(EoF()) .And. !ZZZ->(BoF()) .And. !ZZZ->(Deleted())

        If MsgYesNo("Deseja excluir o registro posicionado?", "Confirmação")

            If RecLock("ZZZ", .F.)
                ZZZ->(DbDelete()) // Realiza a exclusão lógica

                ZZZ->(MsUnlock()) // Finaliza a exclusão e libera o registro
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        EndIf

    EndIf

    RestArea(aAreaZZZ)
    RestArea(aArea)

    // Resultado esperado: Registro excluído logicamente e liberado, caso a exclusão seja confirmada.

Return
