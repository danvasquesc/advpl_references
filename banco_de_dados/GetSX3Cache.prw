/*/{Protheus.doc}
Função: GetSX3Cache()
Objetivo: Consultar informações de um campo cadastrado no dicionário de dados SX3.
Sintaxe: GetSX3Cache(cCampo, cPropriedade)
Parâmetros:
- cCampo: Nome do campo cadastrado no dicionário de dados.
- cPropriedade: Nome do campo da SX3 que contém a informação desejada.
Retorno: Conteúdo da propriedade consultada, conforme seu tipo de dado.
Observações:
- Utiliza o mecanismo de cache do dicionário de dados.
- Permite consultar informações sem manipular diretamente a área de trabalho da SX3.
- X3_TIPO: Tipo de dado do campo.
- X3_TAMANHO: Tamanho do campo.
- X3_DECIMAL: Quantidade de casas decimais.
- X3_TITULO: Título do campo.
- X3_DESCRIC: Descrição do campo.
- X3_PICTURE: Máscara de apresentação.
- X3_FOLDER: Identificação da pasta do campo.
- X3_VALID: Expressão de validação.
- X3_RELACAO: Inicializador padrão.
- X3_CBOX: Opções de um campo Combo.
- X3_F3: Consulta padrão associada ao campo.
- Não altera as informações cadastradas no dicionário.
- Alterações no dicionário podem depender da atualização do cache.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando o tipo de um campo
// --------------------------------------------------
User Function zSX3Ca01()
    Local cTipo := ""

    cTipo := GetSX3Cache("B1_COD", "X3_TIPO")

    MsgInfo("Tipo: " + cTipo, "Atenção")

    // Resultado esperado: Tipo C (Caractere), conforme o cadastro padrão do campo B1_COD.

Return

// --------------------------------------------------
// Exemplo 2: Consultando a pasta de um campo
// --------------------------------------------------
User Function zSX3Ca02()
    Local cPasta := ""

    cPasta := GetSX3Cache("B1_COD", "X3_FOLDER")

    MsgInfo("Pasta: " + cPasta, "Atenção")

    // Resultado esperado: Identificação da pasta cadastrada para o campo B1_COD.

Return

// --------------------------------------------------
// Exemplo 3: Consultando múltiplas propriedades de um campo
// --------------------------------------------------
User Function zSX3Ca03()
    Local cCampo   := "B1_COD"
    Local cTitulo  := ""
    Local cTipo    := ""
    Local cPicture := ""
    Local nTamanho := 0
    Local nDecimal := 0

    cTitulo  := GetSX3Cache(cCampo, "X3_TITULO")
    cTipo    := GetSX3Cache(cCampo, "X3_TIPO")
    cPicture := GetSX3Cache(cCampo, "X3_PICTURE")
    nTamanho := GetSX3Cache(cCampo, "X3_TAMANHO")
    nDecimal := GetSX3Cache(cCampo, "X3_DECIMAL")

    MsgInfo("Campo: " + cCampo + CRLF + ;
            "Título: " + cTitulo + CRLF + ;
            "Tipo: " + cTipo + CRLF + ;
            "Tamanho: " + cValToChar(nTamanho) + CRLF + ;
            "Decimais: " + cValToChar(nDecimal) + CRLF + ;
            "Máscara: " + cPicture, "Atenção")

    // Resultado esperado: Informações do campo B1_COD conforme o dicionário de dados.

Return

// --------------------------------------------------
// Exemplo 4: Montando um array com informações dos campos
// --------------------------------------------------
User Function zSX3Ca04()
    Local aCampos := {"B1_COD", "B1_DESC", "B1_TIPO"}
    Local aDados  := {}
    Local cCampo  := ""
    Local nI      := 0

    For nI := 1 To Len(aCampos)
        cCampo := aCampos[nI]

        aAdd(aDados, {cCampo, GetSX3Cache(cCampo, "X3_TITULO"), GetSX3Cache(cCampo, "X3_TIPO"), GetSX3Cache(cCampo, "X3_TAMANHO"), GetSX3Cache(cCampo, "X3_DECIMAL")})
    Next

    VarInfo("aDados", aDados)

    // Resultado esperado: Array contendo nome, título, tipo, tamanho e decimais de cada campo.

Return
