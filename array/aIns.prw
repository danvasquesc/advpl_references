// ==================================================
// Função: aIns()
// Objetivo: Inserir uma posição Nil em um array.
// Sintaxe: aIns(aArray, nPosicao)
// Parâmetros:
//      aArray   - Array que receberá a inserção.
//      nPosicao - Posição em que será inserido o valor Nil.
// Retorno: Array resultante da inserção.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Inserindo uma posição Nil no array
// ==================================================
User Function zIns01()
    Local aArray := {}

    // Adiciona elementos ao array
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Insere uma posição Nil na segunda posição
    aIns(aArray, 2)

    // Exibe o tamanho e o último elemento do array
    Alert("Tamanho do Array: " + cValToChar(Len(aArray)) + ", último elemento: " + aArray[Len(aArray)])
    // Resultado esperado:
    // Array: {"Dan", Nil, "João", "Gabriel"}
    // Tamanho: 4
    // Último elemento: Gabriel
    // O elemento "Fernando" foi descartado.

Return

// ==================================================
// Exemplo 2: Redimensionando antes da inserção
// ==================================================
User Function zIns02()
    Local aArray := {}

    // Adiciona elementos ao array
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Aumenta o tamanho do array em uma posição
    aSize(aArray, Len(aArray) + 1)

    // Insere uma posição Nil na segunda posição
    aIns(aArray, 2)

    // Exibe o tamanho e o último elemento do array
    Alert("Tamanho do Array: " + cValToChar(Len(aArray)) + ", último elemento: " + aArray[Len(aArray)])
    // Resultado esperado:
    // Array: {"Dan", Nil, "João", "Gabriel", "Fernando"}
    // Tamanho: 5
    // Último elemento: Fernando

Return

// ==================================================
// Exemplo 3: Inserindo um valor em uma posição específica
// ==================================================
User Function zIns03()
    Local aArray := {"Dan", "Gabriel", "Fernando"}

    // Aumenta o tamanho do array
    aSize(aArray, Len(aArray) + 1)

    // Insere uma posição Nil
    aIns(aArray, 2)

    // Atribui um valor à posição inserida
    aArray[2] := "João"

    // Exibe o segundo elemento
    Alert(aArray[2])
    // Resultado esperado:
    // Array: {"Dan", "João", "Gabriel", "Fernando"}
    // Tamanho: 4
    // Segundo elemento: João

Return

// Observações:
// - aIns() não aumenta o tamanho do array.
// - Os elementos seguintes são deslocados para a direita.
// - O último elemento é descartado durante a inserção.
// - Utilize aSize() antes de aIns() para preservar todos os elementos existentes.
// - Utilize a atribuição direta para preencher a posição Nil.
// - Para adicionar elementos ao final, utilize aAdd().
