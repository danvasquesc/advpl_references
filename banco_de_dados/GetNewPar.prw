/*/{Protheus.doc}
Função: GetNewPar()
Objetivo: Consultar um parâmetro do Protheus com possibilidade de definir um valor padrão.
Sintaxe: GetNewPar(cParametro, xPadrao, cFilial)
Parâmetros:
- cParametro: Nome do parâmetro cadastrado na SX6.
- xPadrao: Conteúdo retornado caso o parâmetro não seja encontrado.
- cFilial: Código da filial utilizada na consulta (opcional).
Retorno: Conteúdo do parâmetro encontrado ou valor padrão informado.
Observações:
- Consulta parâmetros cadastrados na tabela SX6.
- Quando a filial não é informada, considera a filial do ambiente atual.
- O valor padrão não substitui necessariamente um parâmetro existente com conteúdo vazio.
- Recomenda-se utilizar um valor padrão do mesmo tipo esperado para o parâmetro.
- Utiliza o mecanismo de cache de parâmetros do Protheus.
- Alterações realizadas durante a execução da mesma thread podem não ser refletidas imediatamente.
- A função não cria nem altera parâmetros.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando um parâmetro com valor padrão
// --------------------------------------------------
User Function zNewPar1()
    Local xConteudo := Nil

    xConteudo := GetNewPar("MV_X_PAR", "Conteúdo Default")

    MsgInfo(cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo do parâmetro ou Conteúdo Default, caso não seja encontrado.

Return

// --------------------------------------------------
// Exemplo 2: Consultando um parâmetro de outra filial
// --------------------------------------------------
User Function zNewPar2()
    Local cFilial  := "02"
    Local xConteudo := Nil

    xConteudo := GetNewPar("MV_X_PAR", "Conteúdo Default", cFilial)

    MsgInfo("Filial: " + cFilial + CRLF + "Conteúdo: " + cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo do parâmetro considerando a filial informada.

Return

// --------------------------------------------------
// Exemplo 3: Consultando um parâmetro lógico
// --------------------------------------------------
User Function zNewPar3()
    Local lPermite := .F.

    lPermite := GetNewPar("MV_X_PERM", .F.)

    If lPermite
        MsgInfo("Operação permitida.", "Atenção")
    Else
        MsgAlert("Operação não permitida.", "Atenção")
    EndIf

    // Resultado esperado: Caso o parâmetro não exista, a operação não será permitida.

Return
