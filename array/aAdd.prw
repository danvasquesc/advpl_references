// ==================================================
// Função: aAdd()
// Objetivo: Adicionar um elemento ao final de um array.
// Sintaxe: aAdd(aArray, xElemento)
// Parâmetros:
//      aArray    - Array que receberá o novo elemento.
//      xElemento - Elemento que será adicionado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Adicionando elementos em um vetor
// ==================================================
User Function zAdd01()
    Local aArray := {}

    // Adiciona elementos ao vetor
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Exibe o terceiro elemento
    Alert(aArray[3])
    // Resultado esperado: Gabriel

Return

// ==================================================
// Exemplo 2: Adicionando elementos em uma matriz
// ==================================================
User Function zAdd02()
    Local aArray := {}

    // Adiciona elementos contendo nome e idade
    aAdd(aArray, {"Dan",      23})
    aAdd(aArray, {"João",     28})
    aAdd(aArray, {"Gabriel",  21})
    aAdd(aArray, {"Fernando", 25})

    // Exibe o nome e a idade do terceiro elemento
    Alert(aArray[3][1] + " tem " + cValToChar(aArray[3][2]) + " anos.")
    // Resultado esperado: Gabriel tem 21 anos.

Return

// Observações:
// - Adiciona o elemento ao final do array.
// - Aumenta automaticamente o tamanho do array.
// - Permite adicionar valores de diferentes tipos.
// - Permite adicionar outros arrays como elementos.
// - Não é necessário utilizar aSize() antes da inclusão.
