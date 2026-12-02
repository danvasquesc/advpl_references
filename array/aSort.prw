// ==================================================
// Função: aSort()
// Objetivo: Ordenar os elementos de um array.
// Sintaxe: aSort(aArray, nInicio, nQuantidade, bOrdem)
// Parâmetros:
//      aArray      - Array que será ordenado.
//      nInicio     - Posição inicial da ordenação (opcional).
//      nQuantidade - Quantidade de elementos a ordenar (opcional).
//      bOrdem      - Bloco de código com o critério de ordenação (opcional).
// Retorno: Array ordenado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Ordenando um array simples
// ==================================================
User Function zSort01()
    Local aDados := {}
    Local nPos   := 0
    Local cMsg   := ""

    // Adiciona elementos ao array
    aAdd(aDados, "Dan")
    aAdd(aDados, "Vasques")
    aAdd(aDados, "Joao")
    aAdd(aDados, "Terminal")
    aAdd(aDados, "Teste")

    // Ordena os elementos em ordem crescente
    aSort(aDados)

    // Percorre os elementos ordenados
    For nPos := 1 To Len(aDados)
        cMsg += "Nome: " + aDados[nPos] + CRLF
    Next

    MsgInfo("Ordenação:" + CRLF + cMsg, "Atenção")
    // Resultado esperado:
    // Vasques
    // Dan
    // Joao
    // Terminal
    // Teste

Return

// ==================================================
// Exemplo 2: Ordenação crescente de uma matriz
// ==================================================
User Function zSort02()
    Local aDados := {}
    Local nPos   := 0
    Local cMsg   := ""

    // Adiciona código, nome e idade
    aAdd(aDados, {"0001", "Dan",   23})
    aAdd(aDados, {"0002", "Vasques",   33})
    aAdd(aDados, {"0003", "Joao",   43})
    aAdd(aDados, {"0004", "Terminal", 53})
    aAdd(aDados, {"0005", "Teste",    63})

    // Ordena pela segunda coluna (nome) - Crescente
    aSort(aDados, , , {|x, y| x[2] < y[2]})

    // Percorre os elementos ordenados
    For nPos := 1 To Len(aDados)

        cMsg += aDados[nPos][2] + ", código " + aDados[nPos][1] + CRLF

    Next

    MsgInfo("Ordenação crescente:" + CRLF + cMsg, "Atenção")
    // Resultado esperado:
    // Vasques, código 0002
    // Dan, código 0001
    // Joao, código 0003
    // Terminal, código 0004
    // Teste, código 0005

Return

// ==================================================
// Exemplo 3: Ordenação decrescente de uma matriz
// ==================================================
User Function zSort03()
    Local aDados := {}
    Local nPos   := 0
    Local cMsg   := ""

    // Adiciona código, nome e idade
    aAdd(aDados, {"0001", "Dan",   23})
    aAdd(aDados, {"0002", "Vasques",   33})
    aAdd(aDados, {"0003", "Joao",   43})
    aAdd(aDados, {"0004", "Terminal", 53})
    aAdd(aDados, {"0005", "Teste",    63})

    // Ordena pela segunda coluna (nome) - Decrescente
    aSort(aDados, , , {|x, y| x[2] > y[2]})

    // Percorre os elementos ordenados
    For nPos := 1 To Len(aDados)

        cMsg += aDados[nPos][2] + ", código " + aDados[nPos][1] + CRLF

    Next

    MsgInfo("Ordenação decrescente:" + CRLF + cMsg, "Atenção")
    // Resultado esperado:
    // Teste, código 0005
    // Terminal, código 0004
    // Joao, código 0003
    // Dan, código 0001
    // Vasques, código 0002

Return

// Observações:
// - Altera a ordem dos elementos do array original.
// - Por padrão, ordena elementos comparáveis de forma crescente.
// - Utilize < para ordenação crescente no bloco de código.
// - Utilize > para ordenação decrescente no bloco de código.
// - Em matrizes, informe a coluna utilizada na comparação.
// - Utilize aClone() antes de ordenar caso seja necessário preservar a ordem do array original.
// - Os elementos comparados devem possuir tipos compatíveis.
