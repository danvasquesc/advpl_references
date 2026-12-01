// ==================================================
// Função: aScan()
// Objetivo: Localizar um elemento dentro de um array.
// Sintaxe: aScan(aArray, xBusca, nInicio, nQuantidade)
// Parâmetros:
//      aArray      - Array em que será realizada a busca.
//      xBusca      - Valor ou bloco de código utilizado na busca.
//      nInicio     - Posição inicial da busca (opcional).
//      nQuantidade - Quantidade de elementos a pesquisar (opcional).
// Retorno:
//      Posição do primeiro elemento encontrado.
//      Retorna 0 caso nenhum elemento seja encontrado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Buscando um elemento em um array simples
// ==================================================
User Function zScan01()
    Local aDados := {}
    Local nPos   := 0

    // Adiciona elementos ao array
    aAdd(aDados, "Dan")
    aAdd(aDados, "Vasques")
    aAdd(aDados, "Joao")
    aAdd(aDados, "Terminal")
    aAdd(aDados, "Teste")

    // Procura pelo nome Atilio
    nPos := aScan(aDados, {|x| AllTrim(Upper(x)) == "VASQUES"})

    If nPos > 0
        MsgInfo("Vasques encontrado na posição " + cValToChar(nPos) + ".", "Atenção")
    Else
        MsgAlert("Vasques não foi encontrado!", "Atenção")
    EndIf
    // Resultado esperado:
    // Vasques encontrado na posição 2

Return

// ==================================================
// Exemplo 2: Buscando a partir de uma posição
// ==================================================
User Function zScan02()
    Local aDados := {}
    Local nPos   := 0

    // Adiciona elementos ao array
    aAdd(aDados, "Dan")
    aAdd(aDados, "Vasques")
    aAdd(aDados, "Joao")
    aAdd(aDados, "Terminal")
    aAdd(aDados, "Teste")

    // Inicia a busca na terceira posição
    nPos := aScan(aDados, {|x| AllTrim(Upper(x)) == "VASQUES"}, 3)

    If nPos > 0
        MsgInfo("Vasques encontrado na posição " + cValToChar(nPos) + ".", "Atenção")
    Else
        MsgAlert("Vasques não foi encontrado a partir da posição 3!", "Atenção")
    EndIf
    // Resultado esperado:
    // nPos = 0
    // O elemento está na posição 2 e a busca começa na posição 3

Return

// ==================================================
// Exemplo 3: Buscando em um array multidimensional
// ==================================================
User Function zScan03()
    Local aDados := {}
    Local nPos   := 0

    // Adiciona código, nome e idade
    aAdd(aDados, {"0001", "Dan",      23})
    aAdd(aDados, {"0002", "Vasques",  33})
    aAdd(aDados, {"0003", "Joao",     43})
    aAdd(aDados, {"0004", "Terminal", 53})
    aAdd(aDados, {"0005", "Teste",    63})

    // Procura pelo nome na segunda coluna
    nPos := aScan(aDados, {|x| AllTrim(Upper(x[2])) == "JOAO"})

    If nPos > 0

        MsgInfo("Joao encontrado na posição " + cValToChar(nPos) + "." + CRLF + ;
                "Código: " + aDados[nPos][1] + CRLF + ;
                "Idade: " + cValToChar(aDados[nPos][3]), "Atenção")

    Else
        MsgAlert("Hudson não foi encontrado!", "Atenção")
    EndIf
    // Resultado esperado:
    // Joao encontrado na posição 3.
    // Código: 0003
    // Idade: 43

Return

// Observações:
// - Retorna a posição do primeiro elemento encontrado.
// - Retorna 0 quando a busca não encontra resultados.
// - O bloco {|x| ...} representa a condição da busca.
// - Upper() permite desconsiderar diferenças entre letras maiúsculas e minúsculas.
// - AllTrim() remove espaços no início e no final do texto.
// - Em arrays multidimensionais, informe a coluna desejada.
// - Sempre valide nPos > 0 antes de acessar aDados[nPos].
