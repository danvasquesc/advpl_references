// ==================================================
// Função: aClone()
// Objetivo: Criar uma cópia independente de um array.
// Sintaxe: aClone(aOrigem)
// Parâmetros:
//      aOrigem - Array que será clonado.
// Retorno: Novo array contendo os elementos do array original.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Clonando um array
// ==================================================
User Function zClone01()
    Local aArray := {}
    Local aOutro := {}

    // Adiciona elementos ao array original
    aAdd(aArray, "Dan")
    aAdd(aArray, "João")
    aAdd(aArray, "Gabriel")
    aAdd(aArray, "Fernando")

    // Cria uma cópia independente do array
    aOutro := aClone(aArray)

    // Altera o primeiro elemento do array clonado
    aOutro[1] := "Dan Vasques"

    // Exibe o primeiro elemento de ambos os arrays
    Alert(aArray[1] + " - " + aOutro[1])
    // Resultado esperado: Dan - Dan Vasques

Return

// Observações:
// - A atribuição direta com := compartilha a referência do array, em vez de criar uma cópia independente.
// - aClone() permite modificar o array clonado sem alterar os elementos do array original.
// - Objetos contidos no array podem continuar compartilhando referências.
