/*/{Protheus.doc}
Função: SoftLock()
Objetivo: Reservar um registro para posterior alteração ou exclusão.
Sintaxe: SoftLock(cAlias)
Parâmetros:
- cAlias: Alias da tabela que terá o registro reservado.
Retorno:
- .T. quando consegue reservar o registro.
- .F. quando não consegue reservar o registro.
Observações:
- Reserva o registro posicionado sem obrigar sua atualização imediata.
- Pode ser utilizada antes da confirmação de alterações em interfaces e browses.
- Não substitui RecLock() para efetivar a gravação.
- Sempre validar o retorno de SoftLock() e RecLock().
- A rotina responsável pela reserva deve garantir sua liberação.
- SoftLock() não participa do controle padrão de transações do ERP.
- Não manter registros bloqueados desnecessariamente.
- Para alterações diretas, normalmente RecLock() é suficiente.
- O tratamento de cancelamento e falhas deve ser implementado antes do uso real.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Reservando um produto para alteração
// --------------------------------------------------
User Function zSoft01()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cCodProd := "COD_AAA"

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código

    If SB1->(DbSeek(FWxFilial("SB1") + cCodProd))

        If SoftLock("SB1") // Reserva o registro para alteração

            // Realizar as validações necessárias antes da efetivação da alteração

            If RecLock("SB1", .F.)

                SB1->B1_X_CAMPO := "AAA"

                SB1->(MsUnlock()) // Finaliza a alteração e libera o registro

            Else
                // Tratamento ilustrativo: implementar a liberação da reserva do SoftLock() conforme a API homologada no ambiente.
                MsgAlert("Não foi possível bloquear o registro para alteração.", "Atenção")
            EndIf

        Else
            MsgAlert("Não foi possível reservar o registro.", "Atenção")
        EndIf

    Else
        MsgAlert("Produto não encontrado.", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Registro reservado, campo B1_X_CAMPO atualizado para AAA e registro liberado, caso a operação seja bem-sucedida.

Return
