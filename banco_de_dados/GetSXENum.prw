/*/{Protheus.doc}
Função: GetSXENum()
Objetivo: Reservar a próxima numeração sequencial de um campo.
Sintaxe: GetSXENum(cAlias, cCampo)
Parâmetros:
- cAlias: Alias da tabela que possui o controle de numeração.
- cCampo: Nome do campo que receberá a numeração.
Retorno: Numeração reservada em formato caractere.
Observações:
- Utiliza o mecanismo de controle de numeração configurado no Protheus.
- Pode trabalhar com as tabelas SXE e SXF ou com o servidor de numeração.
- A reserva deve ser confirmada com ConfirmSX8() ou cancelada com RollBackSX8().
- Não realiza a inclusão automática de registros.
- Confirmar a numeração somente quando a operação correspondente for bem-sucedida.
- Não garante, isoladamente, que o código esteja disponível na tabela de destino.
- Verificar se a rotina padrão já possui controle de numeração.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Obtendo a próxima numeração sequencial
// --------------------------------------------------
User Function zGetSX01()
    Local cCodigo := ""

    cCodigo := GetSXENum("SA1", "A1_COD") // Reserva o próximo código

    RollBackSX8() // Cancela a reserva, pois não haverá inclusão

    MsgInfo("Código reservado: " + cCodigo, "Atenção")

    // Resultado esperado: Exibe o código obtido e cancela sua reserva.

Return

// --------------------------------------------------
// Exemplo 2: Controlando a utilização da numeração
// --------------------------------------------------
User Function zGetSX02()
    Local cCodigo := ""
    Local lGravou := .F.

    Begin Transaction

        cCodigo := GetSXENum("SA1", "A1_COD")

        // Realizar a inclusão do registro neste ponto.
        // lGravou deve receber .T. somente se a gravação for realizada com sucesso.

        If lGravou
            ConfirmSX8() // Confirma a utilização da numeração
        Else
            RollBackSX8() // Cancela a reserva da numeração
        EndIf

    End Transaction

    // Resultado esperado: Como não houve inclusão, a reserva será cancelada.

Return
