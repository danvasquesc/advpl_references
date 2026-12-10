/*/{Protheus.doc}
Função: RollBackSX8()
Objetivo: Cancelar uma reserva de numeração realizada pelo GetSXENum().
Sintaxe: RollBackSX8()
Parâmetros: Não possui.
Retorno: Não possui.
Observações:
- Trabalha em conjunto com GetSXENum() e ConfirmSX8().
- Utilizada quando uma numeração reservada não será aproveitada.
- Pode ser utilizada no tratamento de erros de rotinas automáticas.
- Não deve ser confundida com DisarmTransaction().
- Não desfaz alterações realizadas nos registros do banco de dados.
- Não deve ser utilizada para estornar uma numeração já confirmada.
- Verificar se a rotina padrão já possui controle de numeração.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Reservando e estornando uma numeração
// --------------------------------------------------
User Function zRollSX01()
    Local cCodigo := ""

    Begin Transaction

        cCodigo := GetSXENum("SA1", "A1_COD") // Reserva o próximo código do cadastro de clientes

        ConOut("Código reservado: " + cCodigo) // Exibe o código reservado

        RollBackSX8() // Cancela a reserva da numeração

    End Transaction

    MsgInfo("Numeração estornada: " + cCodigo, "Atenção")

    // Resultado esperado: A reserva da numeração é cancelada.

Return

// --------------------------------------------------
// Exemplo 2: Controlando a confirmação da numeração
// --------------------------------------------------
User Function zRollSX02()
    Local cCodigo := ""
    Local lGravou := .F.

    Begin Transaction

        cCodigo := GetSXENum("SA1", "A1_COD") // Reserva o próximo código do cliente

        // Realizar a inclusão do registro neste ponto. lGravou deve receber .T. somente se a gravação for realizada com sucesso.
        If lGravou
            ConfirmSX8() // Confirma a utilização da numeração
        Else
            RollBackSX8() // Cancela a reserva da numeração
        EndIf

    End Transaction

    // Resultado esperado: Como não houve inclusão neste exemplo, a reserva da numeração será cancelada.

Return
