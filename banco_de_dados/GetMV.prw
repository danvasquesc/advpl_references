/*/{Protheus.doc}
Função: GetMV()
Objetivo: Consultar o conteúdo de um parâmetro do Protheus.
Sintaxe: GetMV(cParametro)
Parâmetros:
- cParametro: Nome do parâmetro cadastrado na SX6.
Observações:
- Consulta parâmetros cadastrados na tabela SX6.
- Considera o contexto da filial em execução.
- Pode retornar diferentes tipos de dados, conforme o cadastro do parâmetro.
- Caso o parâmetro não exista, poderá apresentar uma mensagem de help.
- Para parâmetros opcionais, avaliar a utilização de GetNewPar() ou SuperGetMV().
- A função realiza apenas a consulta, não altera o parâmetro.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando um parâmetro customizado
// --------------------------------------------------
User Function zGetMV01()
    Local xConteudo := Nil

    xConteudo := GetMV("MV_X_PAR") // Busca o conteúdo do parâmetro customizado

    MsgInfo(cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo cadastrado no parâmetro MV_X_PAR.

Return

// --------------------------------------------------
// Exemplo 2: Consultando um parâmetro padrão
// --------------------------------------------------
User Function zGetMV02()
    Local xConteudo := Nil

    xConteudo := GetMV("MV_ESTNEG") // Busca o conteúdo do parâmetro padrão

    MsgInfo(cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo cadastrado no parâmetro MV_ESTNEG.

Return
