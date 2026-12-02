// ==================================================
// Função: aSize()
// Objetivo: Redimensionar o tamanho de um array.
// Sintaxe: aSize(aArray, nNovoTamanho)
// Parâmetros:
//      aArray       - Array que será redimensionado.
//      nNovoTamanho - Novo tamanho do array.
// Retorno: Array redimensionado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Diminuindo o tamanho do array
// ==================================================
User Function zSize01()
    Local aDados := {}

    // Adiciona código, nome e idade
    aAdd(aDados, {"0001", "Dan",      23})
    aAdd(aDados, {"0002", "Vasques",  33})
    aAdd(aDados, {"0003", "Joao",     43})
    aAdd(aDados, {"0004", "Terminal", 53})
    aAdd(aDados, {"0005", "Teste",    63})

    // Reduz o tamanho do array para quatro elementos
    aSize(aDados, 4)

    MsgInfo("Tamanho do array: " + cValToChar(Len(aDados)), "Atenção")
    // Resultado esperado:
    // Tamanho do array: 4
    // O registro de código 0005 foi removido.

Return

// ==================================================
// Exemplo 2: Aumentando o tamanho do array
// ==================================================
User Function zSize02()
    Local aDados := {}

    // Adiciona código, nome e idade
    aAdd(aDados, {"0001", "Dan",   23})
    aAdd(aDados, {"0002", "Vasques",   33})
    aAdd(aDados, {"0003", "Joao",   43})
    aAdd(aDados, {"0004", "Terminal", 53})
    aAdd(aDados, {"0005", "Teste",    63})

    // Aumenta o tamanho do array para seis elementos
    aSize(aDados, 6)

    // Preenche a nova posição
    aDados[6] := {"0006", "Novo", 73}

    MsgInfo("Tamanho do array: " + cValToChar(Len(aDados)) + CRLF + ;
            "Código: " + aDados[6][1] + CRLF + ;
            "Nome: " + aDados[6][2] + CRLF + ;
            "Idade: " + cValToChar(aDados[6][3]), "Atenção")
    // Resultado esperado:
    // Tamanho do array: 6
    // Código: 0006
    // Nome: Novo
    // Idade: 73

Return

// Observações:
// - Altera o tamanho do próprio array.
// - Ao aumentar, as novas posições recebem Nil.
// - Ao diminuir, os elementos excedentes são descartados.
// - aSize(aArray, 0) remove todos os elementos.
// - Pode ser utilizada em conjunto com aDel() e aIns().
// - Em arrays multidimensionais, redimensiona a dimensão correspondente ao array informado.
