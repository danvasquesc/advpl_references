/*/{Protheus.doc}
Função: ConfirmSX8()
Objetivo: Confirmar a utilização de uma numeração reservada pelo GetSXENum().
Sintaxe: ConfirmSX8()
Observações:
- Trabalha em conjunto com GetSXENum() e RollBackSX8().
- Confirma a utilização de uma numeração previamente reservada.
- Utiliza o mecanismo de controle de numeração configurado no Protheus.
- Deve ser utilizada somente quando a operação correspondente for bem-sucedida.
- Não realiza a inclusão automática de registros.
- Não substitui o controle de transações do banco de dados.
- Caso a operação seja cancelada ou não seja concluída, utilizar RollBackSX8().
- Verificar se a rotina padrão já possui controle próprio de numeração.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Controlando a confirmação da numeração
// --------------------------------------------------
User Function zConfS01()
    Local aArea   := GetArea()
    Local cCodigo := ""
    Local lGravou := .F.

    Begin Transaction

        cCodigo := GetSXENum("SA1", "A1_COD") // Reserva o próximo código do cliente

        // Realizar a inclusão e as validações do registro neste ponto.
        // lGravou deve receber .T. somente se a gravação for bem-sucedida.

        If lGravou
            ConfirmSX8() // Confirma a utilização da numeração
        Else
            RollBackSX8() // Cancela a reserva da numeração
        EndIf

    End Transaction

    If lGravou
        MsgInfo("Numeração confirmada: " + cCodigo, "Atenção")
    Else
        MsgInfo("Reserva cancelada: " + cCodigo, "Atenção")
    EndIf

    RestArea(aArea)

    // Resultado esperado: Como não houve inclusão neste exemplo, a reserva da numeração será cancelada.

Return
