/*/{Protheus.doc}
Função: OpenSXs()
Objetivo: Realizar a abertura de tabelas do dicionário de dados do Protheus.
Sintaxe: Função interna, sem contrato público de utilização confirmado.
Parâmetros:
- A assinatura completa não possui documentação pública confirmada.
- No exemplo legado, são informados a empresa, o alias auxiliar e a tabela do dicionário.
Observações:
- Função de propriedade interna da TOTVS.
- Não recomendada para utilização em novas customizações.
- Pode apresentar alterações de comportamento entre releases.
- A abertura direta do dicionário de dados não é recomendada.
- Utilizar funções documentadas para consultar informações do dicionário.
- GetSX3Cache() permite consultar informações específicas dos campos da SX3.
- FWX3Titulo() permite consultar o título de um campo.
- O exemplo legado foi mantido apenas para referência histórica.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo legado: Abertura da tabela SX3
// --------------------------------------------------
// Chamada encontrada em fontes antigos: OpenSXs(Nil, Nil, Nil, Nil, "02", "SX3TST", "SX3", Nil, .F.)
// A chamada foi mantida comentada por se tratar de uma função interna.

// --------------------------------------------------
// Exemplo 1: Consultando informações da SX3 sem OpenSXs()
// --------------------------------------------------
User Function zOpenSX1()
    Local cCampo   := "B1_COD"
    Local cTitulo  := ""
    Local cTipo    := ""
    Local nTamanho := 0

    cTitulo  := GetSX3Cache(cCampo, "X3_TITULO")
    cTipo    := GetSX3Cache(cCampo, "X3_TIPO")
    nTamanho := GetSX3Cache(cCampo, "X3_TAMANHO")

    MsgInfo("Campo: " + cCampo + CRLF + ;
            "Título: " + cTitulo + CRLF + ;
            "Tipo: " + cTipo + CRLF + ;
            "Tamanho: " + cValToChar(nTamanho), "Atenção")

    // Resultado esperado: Informações do campo B1_COD conforme o dicionário atual.

Return

// --------------------------------------------------
// Exemplo 2: Montando aHeader através de GetSX3Cache()
// --------------------------------------------------
User Function zOpenSX2()
    Local aCampos := {"B1_COD", "B1_DESC"}
    Local aHeader := {}
    Local cCampo  := ""
    Local nI      := 0

    For nI := 1 To Len(aCampos)
        cCampo := aCampos[nI]

        aAdd(aHeader, {;
            GetSX3Cache(cCampo, "X3_TITULO"), ;
            GetSX3Cache(cCampo, "X3_CAMPO"), ;
            GetSX3Cache(cCampo, "X3_PICTURE"), ;
            GetSX3Cache(cCampo, "X3_TAMANHO"), ;
            GetSX3Cache(cCampo, "X3_DECIMAL"), ;
            GetSX3Cache(cCampo, "X3_VALID"), ;
            GetSX3Cache(cCampo, "X3_USADO"), ;
            GetSX3Cache(cCampo, "X3_TIPO"), ;
            GetSX3Cache(cCampo, "X3_F3"), ;
            GetSX3Cache(cCampo, "X3_CONTEXT"), ;
            GetSX3Cache(cCampo, "X3_CBOX"), ;
            GetSX3Cache(cCampo, "X3_RELACAO"), ;
            ".T."})

    Next

    VarInfo("aHeader", aHeader)

    // Resultado esperado: Array aHeader contendo os metadados dos dois campos.

Return
