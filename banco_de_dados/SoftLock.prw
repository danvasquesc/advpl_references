// ==================================================
// Função: SoftLock()
// Objetivo: Reservar um registro para posterior alteração ou exclusão.
// Sintaxe: SoftLock(cAlias)
// Parâmetros:
//      cAlias - Alias da tabela que terá o registro reservado.
// Retorno: .T. se conseguiu reservar o registro ou .F. caso contrário.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Reservando um produto para alteração
// ==================================================
User Function zSoft01()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cCodProd := "COD_AAA"

    // Seleciona a tabela de produtos
    DbSelectArea("SB1")

    // Define o índice: Filial + Código
    SB1->(DbSetOrder(1))

    // Posiciona no produto desejado
    If SB1->(DbSeek(FWxFilial("SB1") + cCodProd))

        // Reserva o registro para alteração
        If SoftLock("SB1")

            // Neste ponto podem ser realizadas validações
            // antes da efetivação da alteração.

            If RecLock("SB1", .F.)

                // Altera o conteúdo do campo customizado
                SB1->B1_X_CAMPO := "AAA"

                // Finaliza a alteração e libera o registro
                SB1->(MsUnlock())

            Else

                // Fluxo ilustrativo:
                // Tratar a falha e liberar a reserva do SoftLock
                // conforme a API homologada no ambiente.

            EndIf

        Else
            MsgAlert("Não foi possível reservar o registro.", "Atenção")
        EndIf

    Else
        MsgAlert("Produto não encontrado.", "Atenção")
    EndIf

    // Restaura as áreas de trabalho
    RestArea(aAreaSB1)
    RestArea(aArea)

Return

// Observações:
// - Reserva o registro posicionado sem obrigar sua atualização imediata.
// - Pode ser utilizada antes da confirmação de alterações em interfaces e browses.
// - Não substitui RecLock() para efetivar a gravação.
// - Sempre valide o retorno de SoftLock() e RecLock().
// - A rotina responsável pela reserva deve garantir sua liberação.
// - SoftLock() não participa do controle padrão de transações do ERP.
// - Não manter registros bloqueados desnecessariamente.
// - Para alterações diretas, normalmente RecLock() é suficiente.
// - O tratamento de cancelamento e falhas deve ser implementado antes do uso real.
// - Exemplos adaptados do Terminal de Informação.
