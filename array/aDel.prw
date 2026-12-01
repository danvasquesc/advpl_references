// ==================================================
// Função: aDel()
// Objetivo: Excluir um elemento de um array.
// Sintaxe: aDel(aArray, nPosicao)
// Parâmetros:
//      aArray   - Array que terá um elemento excluído.
//      nPosicao - Posição do elemento que será excluído.
// Retorno: Array resultante da exclusão.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Excluindo um elemento do array
// ==================================================
User Function zDel01()
    Local aArray := {}

    // Adiciona elementos ao array
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Exclui o segundo elemento
    aDel(aArray, 2)

    // Exibe o tamanho e o segundo elemento do array
    Alert("Tamanho do Array: " + cValToChar(Len(aArray)) + ", 2º elemento: " + cValToChar(aArray[2]))
    // Resultado esperado:
    // Array: {"Dan", "Gabriel", "Fernando", Nil}
    // Tamanho: 4
    // Segundo elemento: Gabriel

Return

// ==================================================
// Exemplo 2: Excluindo um elemento e redimensionando
// ==================================================
User Function zDel02()
    Local aArray := {}

    // Adiciona elementos ao array
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Exclui o segundo elemento
    aDel(aArray, 2)

    // Redimensiona o array, removendo a posição Nil
    aSize(aArray, Len(aArray) - 1)

    // Exibe o tamanho e o segundo elemento do array
    Alert("Tamanho do Array: " + cValToChar(Len(aArray)) + ", 2º elemento: " + cValToChar(aArray[2]))
    // Resultado esperado:
    // Array: {"Dan", "Gabriel", "Fernando"}
    // Tamanho: 3
    // Segundo elemento: Gabriel

Return

// Observações:
// - aDel() não altera o tamanho do array.
// - Os elementos seguintes são deslocados para a esquerda.
// - A última posição recebe o valor Nil.
// - Utilize aSize() para remover a posição excedente.
// - Verifique se a posição informada existe no array.
// - Ao excluir vários elementos por posição em um loop, recomenda-se percorrer o array de trás para frente.
