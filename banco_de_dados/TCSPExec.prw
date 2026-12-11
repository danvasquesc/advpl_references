/*/{Protheus.doc}
Função: TCSPExec()
Objetivo: Executar uma Stored Procedure no banco de dados.
Sintaxe: TCSPExec(cProcedure, xParametro1, xParametro2, ...)
Parâmetros:
- cProcedure: Nome da Stored Procedure existente no banco de dados.
- xParametro1: Primeiro parâmetro da procedure (quando necessário).
- xParametro2: Segundo parâmetro da procedure (quando necessário).
- Demais parâmetros: Conforme a definição da procedure.
Retorno:
- Array contendo os valores retornados pelos parâmetros de saída.
- Nil quando não existem valores de retorno ou quando ocorre determinado erro.
Observações:
- A Stored Procedure deve existir no banco de dados.
- Depende de uma conexão válida com o banco através do DBAccess.
- A ordem e os tipos dos parâmetros devem corresponder à definição da procedure.
- Pode ser utilizada para executar processamentos definidos diretamente no banco.
- Utilizar TCSQLError() para auxiliar no diagnóstico de erros SQL.
- O retorno Nil não indica necessariamente uma falha.
- Validar o comportamento e os parâmetros de saída da procedure.
- Alterações diretas no banco podem ignorar regras de negócio do Protheus.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Executando uma procedure com dois parâmetros
// --------------------------------------------------
User Function zSPExec1()
    Local cProcedure := "X_PROC01"
    Local cVar1      := "AAA"
    Local cVar2      := "BBB"
    Local xRetorno   := Nil
    Local nI         := 0

    xRetorno := TCSPExec(cProcedure, cVar1, cVar2)

    If ValType(xRetorno) == "A"

        For nI := 1 To Len(xRetorno)
            ConOut("Retorno " + cValToChar(nI) + ": " + cValToChar(xRetorno[nI]))
        Next

    Else
        ConOut("Procedure sem retorno ou com possível erro.")
        ConOut("Diagnóstico SQL: " + TCSQLError())
    EndIf

    // Resultado esperado: Execução da procedure e exibição dos valores de retorno, quando existentes.

Return
