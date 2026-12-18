/*/{Protheus.doc}
Função: Posicione()
Objetivo: Localizar um registro através de uma chave de pesquisa e retornar o conteúdo de um campo.
Sintaxe: Posicione(cAlias, nOrdem, cChave, cCampo)
Parâmetros:
- cAlias: Alias da tabela que será pesquisada.
- nOrdem: Ordem de índice utilizada na pesquisa.
- cChave: Expressão correspondente à chave do índice.
- cCampo: Nome do campo cujo conteúdo será retornado.
Retorno: Conteúdo do campo localizado, conforme seu tipo de dado.
Observações:
- Realiza a pesquisa utilizando a ordem de índice informada.
- A chave deve respeitar a composição e o tamanho dos campos do índice.
- Utilizar FWxFilial() para respeitar o compartilhamento da tabela.
- Utilizar TamSX3() e PadR() quando necessário para ajustar o tamanho dos campos.
- Verificar a composição do índice através de IndexKey().
- É útil para consultar informações pontuais de outras tabelas.
- Pode simplificar operações que utilizariam DbSeek() seguido da leitura de um campo.
- Um retorno vazio não significa necessariamente que o registro não existe.
- Quando for necessário validar explicitamente a existência do registro, utilizar DbSeek().
- Para consultas repetitivas envolvendo grandes volumes, avaliar consultas SQL com JOIN.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando a descrição de um produto
// --------------------------------------------------
User Function zPosic01()
    Local cCodigo := "000324"
    Local cDescr  := ""

    cCodigo := PadR(cCodigo, TamSX3("B1_COD")[1])

    // Índice 1 da SB1: Filial + Código
    cDescr := Posicione("SB1", 1, FWxFilial("SB1") + cCodigo, "B1_DESC")

    If !Empty(cDescr)
        MsgInfo("Descrição: " + AllTrim(cDescr), "Atenção")
    Else
        MsgAlert("Descrição não localizada ou sem conteúdo!", "Atenção")
    EndIf

    // Resultado esperado: Descrição do produto de código 000324, caso localizado.

Return

// --------------------------------------------------
// Exemplo 2: Consultando o nome de um cliente
// --------------------------------------------------
User Function zPosic02()
    Local cCodigo := "000001"
    Local cLoja   := "01"
    Local cNome   := ""

    cCodigo := PadR(cCodigo, TamSX3("A1_COD")[1])
    cLoja   := PadR(cLoja, TamSX3("A1_LOJA")[1])

    // Índice 1 da SA1: Filial + Código + Loja
    cNome := Posicione("SA1", 1, FWxFilial("SA1") + cCodigo + cLoja, "A1_NOME")

    If !Empty(cNome)
        MsgInfo("Nome: " + AllTrim(cNome), "Atenção")
    Else
        MsgAlert("Nome não localizado ou sem conteúdo!", "Atenção")
    EndIf

    // Resultado esperado: Nome do cliente correspondente ao código e à loja informados.

Return

// --------------------------------------------------
// Exemplo 3: Consultando o nome de um fornecedor
// --------------------------------------------------
User Function zPosic03()
    Local cCodigo := "000001"
    Local cLoja   := "01"
    Local cNome   := ""

    cCodigo := PadR(cCodigo, TamSX3("A2_COD")[1])
    cLoja   := PadR(cLoja, TamSX3("A2_LOJA")[1])

    // Índice 1 da SA2: Filial + Código + Loja
    cNome := Posicione("SA2", 1, FWxFilial("SA2") + cCodigo + cLoja, "A2_NOME")

    If !Empty(cNome)
        MsgInfo("Fornecedor: " + AllTrim(cNome), "Atenção")
    Else
        MsgAlert("Nome não localizado ou sem conteúdo!", "Atenção")
    EndIf

    // Resultado esperado: Nome do fornecedor correspondente ao código e à loja informados.

Return

// --------------------------------------------------
// Exemplo 4: Consultando um campo numérico
// --------------------------------------------------
User Function zPosic04()
    Local cCodigo := "000324"
    Local xPeso   := Nil

    cCodigo := PadR(cCodigo, TamSX3("B1_COD")[1])

    xPeso := Posicione("SB1", 1, FWxFilial("SB1") + cCodigo, "B1_PESO")

    If ValType(xPeso) == "N"
        MsgInfo("Peso retornado: " + cValToChar(xPeso), "Atenção")
    Else
        MsgAlert("Não foi retornado um conteúdo numérico!", "Atenção")
    EndIf

    // Resultado esperado: Conteúdo numérico do campo B1_PESO, conforme o resultado da pesquisa.

Return
