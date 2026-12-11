/*/{Protheus.doc}
Função: RecLock()
Objetivo: Bloquear um registro para inclusão, alteração ou exclusão.
Sintaxe: RecLock(cAlias, lInclusao)
Parâmetros:
- cAlias: Alias da tabela que será manipulada.
- lInclusao: .T. para inclusão ou .F. para alteração/exclusão.
Retorno:
- .T. quando consegue realizar o bloqueio.
- .F. quando não consegue realizar o bloqueio.
Observações:
- RecLock(cAlias, .T.) inicia a inclusão de um registro.
- RecLock(cAlias, .F.) bloqueia um registro existente.
- Sempre validar o retorno antes de manipular os campos.
- Utilizar MsUnlock() após finalizar a manipulação.
- O alias deve estar aberto e permitir gravação.
- Não utilizar em aliases de consultas SQL somente leitura.
- Verificar o posicionamento antes de realizar alterações ou exclusões.
- Evitar manter registros bloqueados por períodos prolongados.
- Utilizar transações quando a operação exigir atomicidade.
- Alterações diretas não executam necessariamente as regras de negócio do ERP.
- Priorizar MVC ou MsExecAuto() quando houver uma rotina padrão disponível.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Incluindo um registro em uma tabela customizada
// --------------------------------------------------
User Function zRecLk01()
    Local aArea    := GetArea()
    Local aAreaZZZ := ZZZ->(GetArea())

    DbSelectArea("ZZZ")

    If RecLock("ZZZ", .T.) // Bloqueia para inclusão
        ZZZ->ZZZ_FILIAL := FWxFilial("ZZZ")
        ZZZ->ZZZ_CAMP01 := "AAA"
        ZZZ->ZZZ_CAMP02 := "BBB"
        ZZZ->ZZZ_CAMP03 := "CCC"
        ZZZ->ZZZ_CAMP04 := "DDD"

        ZZZ->(MsUnlock()) // Finaliza a inclusão
    Else
        MsgStop("Não foi possível incluir o registro.", "Atenção")
    EndIf

    RestArea(aAreaZZZ)
    RestArea(aArea)

    // Resultado esperado: Novo registro incluído na tabela ZZZ.

Return

// --------------------------------------------------
// Exemplo 2: Alterando um registro localizado por DbSeek()
// --------------------------------------------------
User Function zRecLk02()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cCodProd := "COD_AAA"

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código

    If SB1->(DbSeek(FWxFilial("SB1") + cCodProd))

        If AllTrim(SB1->B1_COD) == cCodProd .And. !SB1->(Deleted())

            If RecLock("SB1", .F.) // Bloqueia para alteração
                SB1->B1_X_CAMPO := "AAA"

                SB1->(MsUnlock()) // Finaliza a alteração
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        EndIf

    Else
        MsgAlert("Produto não encontrado.", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Campo B1_X_CAMPO atualizado para AAA, caso a operação seja bem-sucedida.

Return

// --------------------------------------------------
// Exemplo 3: Alterando um registro localizado por DbGoTo()
// --------------------------------------------------
User Function zRecLk03()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local nRecNo   := 41574
    Local cCodProd := "COD_AAA"

    DbSelectArea("SB1")
    SB1->(DbGoTo(nRecNo)) // Posiciona no registro desejado

    If !SB1->(EoF()) .And. !SB1->(BoF())

        // Valida se o registro corresponde ao produto e à filial esperados
        If SB1->(RecNo()) == nRecNo .And. SB1->B1_FILIAL == FWxFilial("SB1") .And. AllTrim(SB1->B1_COD) == cCodProd .And. !SB1->(Deleted())

            If RecLock("SB1", .F.)
                SB1->B1_X_CAMPO := "CCC"

                SB1->(MsUnlock())
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        Else
            MsgAlert("O registro não corresponde ao produto esperado.", "Atenção")
        EndIf

    Else
        MsgAlert("Registro não encontrado.", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Campo B1_X_CAMPO atualizado para CCC, caso o registro seja válido.

Return

// --------------------------------------------------
// Exemplo 4: Excluindo um registro de uma tabela customizada
// --------------------------------------------------
User Function zRecLk04()
    Local aArea    := GetArea()
    Local aAreaZZZ := ZZZ->(GetArea())

    DbSelectArea("ZZZ")

    // Considera que a tabela já está posicionada no registro que deverá ser excluído
    If !ZZZ->(EoF()) .And. !ZZZ->(BoF()) .And. !ZZZ->(Deleted())

        If MsgYesNo("Deseja excluir o registro posicionado?", "Confirmação")

            If RecLock("ZZZ", .F.)
                ZZZ->(DbDelete()) // Realiza a exclusão lógica

                ZZZ->(MsUnlock())
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        EndIf

    EndIf

    RestArea(aAreaZZZ)
    RestArea(aArea)

    // Resultado esperado: Registro marcado como excluído logicamente, caso a exclusão seja confirmada.

Return

// --------------------------------------------------
// Exemplo 5: Validando o retorno de RecLock()
// --------------------------------------------------
User Function zRecLk05()

    // Considera que a tabela ZZZ está aberta e posicionada
    If !ZZZ->(EoF()) .And. !ZZZ->(BoF()) .And. !ZZZ->(Deleted())

        If RecLock("ZZZ", .F.)
            ConOut("Registro bloqueado com sucesso.")

            // Realizar as alterações necessárias neste ponto

            ZZZ->(MsUnlock())
        Else
            MsgStop("Não foi possível bloquear o registro para alteração!", "Atenção")
        EndIf

    EndIf

    // Resultado esperado: Mensagem correspondente ao resultado do bloqueio.

Return
