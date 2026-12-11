/*/{Protheus.doc}
Função: SuperGetMV()
Objetivo: Consultar um parâmetro do Protheus utilizando cache e valor padrão.
Sintaxe: SuperGetMV(cParametro, lHelp, xPadrao, cFilial)
Parâmetros:
- cParametro: Nome do parâmetro cadastrado na SX6.
- lHelp: Indica se deve exibir um help quando o parâmetro não for encontrado.
- xPadrao: Conteúdo retornado caso o parâmetro não seja encontrado (opcional).
- cFilial: Código da filial utilizada na consulta (opcional).
Retorno: Conteúdo do parâmetro encontrado ou valor padrão informado.
Observações:
- Utiliza cache para reduzir acessos repetitivos à base de dados.
- .T. permite a apresentação do help quando o parâmetro não existe.
- .F. evita a apresentação desse help.
- Recomenda-se utilizar um valor padrão do mesmo tipo esperado para o parâmetro.
- Pode consultar parâmetros de uma filial específica.
- Indicada para parâmetros consultados repetidamente durante um processamento.
- Alterações realizadas durante a execução da mesma thread podem não ser refletidas imediatamente.
- Para consultas que exigem o conteúdo atualizado diretamente da base, avaliar GetMV().
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando um parâmetro customizado
// --------------------------------------------------
User Function zSupMV01()
    Local xConteudo := Nil

    xConteudo := SuperGetMV("MV_X_PAR", .F., "Conteúdo Default")

    MsgInfo(cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo do parâmetro ou Conteúdo Default.

Return

// --------------------------------------------------
// Exemplo 2: Consultando um parâmetro padrão
// --------------------------------------------------
User Function zSupMV02()
    Local xConteudo := Nil

    xConteudo := SuperGetMV("MV_ESTNEG", .F.)

    MsgInfo(cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo cadastrado no parâmetro MV_ESTNEG.

Return

// --------------------------------------------------
// Exemplo 3: Consultando um parâmetro de outra filial
// --------------------------------------------------
User Function zSupMV03()
    Local cFilial   := "02"
    Local xConteudo := Nil

    xConteudo := SuperGetMV("MV_X_PAR", .F., "Conteúdo Default", cFilial)

    MsgInfo("Filial: " + cFilial + CRLF + "Conteúdo: " + cValToChar(xConteudo), "Atenção")

    // Resultado esperado: Conteúdo do parâmetro considerando a filial informada.

Return

// --------------------------------------------------
// Exemplo 4: Consultando um parâmetro numérico
// --------------------------------------------------
User Function zSupMV04()
    Local nLimite := 0

    nLimite := SuperGetMV("MV_X_LIM", .F., 100)

    MsgInfo("Limite configurado: " + cValToChar(nLimite), "Atenção")

    // Resultado esperado: Limite cadastrado no parâmetro ou 100, caso não exista.

Return
