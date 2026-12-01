// ==================================================
// Função: Array()
// Objetivo: Criar um array com dimensões predefinidas.
// Sintaxe: Array(nDimensao1, nDimensao2, ...)
// Parâmetros:
//      nDimensao1 - Quantidade de elementos da primeira dimensão.
//      nDimensao2 - Quantidade de elementos da segunda dimensão (opcional).
// Retorno: Array com as dimensões informadas, inicializado com Nil.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Criando um array simples
// ==================================================
User Function zArray01()
    Local aDados := Array(3)
    Local nAtual := 0

    // Preenche as posições do array
    aDados[1] := "Dan"
    aDados[2] := "Joao"
    aDados[3] := "Gustavo"

    // Percorre e exibe os elementos
    For nAtual := 1 To Len(aDados)

        MsgInfo("[" + cValToChar(nAtual) + "] " + aDados[nAtual], "Atenção")

    Next

    // Resultado esperado:
    // [1] Dan
    // [2] Joao
    // [3] Gustavo
Return

// ==================================================
// Exemplo 2: Criando um array multidimensional
// ==================================================
User Function zArray02()
    Local aDadosMult := Array(2, 3)
    Local nAtual     := 0

    // Preenche as linhas do array
    aDadosMult[1] := {"Dan", "XXX", "23"}
    aDadosMult[2] := {"Joao", "YYY", "33"}

    // Percorre e exibe os dados
    For nAtual := 1 To Len(aDadosMult)

        MsgInfo("[" + cValToChar(nAtual) + "] " + aDadosMult[nAtual][1] + ", RG: " + aDadosMult[nAtual][2] + ", Idade: " + aDadosMult[nAtual][3], "Atenção")

    Next
    // Resultado esperado:
    // [1] Dan, RG: XXX, Idade: 23
    // [2] Joao, RG: YYY, Idade: 33

Return

// Observações:
// - Os índices de um array em ADVPL começam em 1.
// - As posições inicialmente recebem o valor Nil.
// - Array(2, 3) cria duas linhas com três posições cada.
// - Utilize Len() para consultar o tamanho do array.
// - Utilize aAdd() para adicionar novos elementos.
// - Utilize aSize() para redimensionar um array existente.
