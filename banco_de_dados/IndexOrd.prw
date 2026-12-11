/*/{Protheus.doc}
Função: IndexOrd()
Objetivo: Obter o número da ordem de índice atualmente utilizada por um alias.
Sintaxe: ALIAS->(IndexOrd())
Retorno:
- Número da ordem de índice atual.
- Retorna 0 quando não existe uma ordem de índice ativa.
Observações:
- Retorna um valor numérico.
- Não retorna a expressão da chave do índice.
- Para obter a expressão do índice, utilizar IndexKey().
- Pode ser utilizada em conjunto com DbSetOrder().
- A ordem dos índices pode variar conforme o dicionário de dados do ambiente.
- O alias informado deve estar aberto.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando o índice atual
// --------------------------------------------------
User Function zIdxOr01()
    Local nIndice := 0

    nIndice := SB1->(IndexOrd())

    MsgInfo("Índice atual da SB1: " + cValToChar(nIndice), "Atenção")

    // Resultado esperado: Número da ordem de índice atualmente utilizada pela SB1.

Return

// --------------------------------------------------
// Exemplo 2: Salvando e restaurando o índice
// --------------------------------------------------
User Function zIdxOr02()
    Local aAreaSB1 := SB1->(GetArea())
    Local nIndice  := SB1->(IndexOrd())

    SB1->(DbSetOrder(1)) // Altera temporariamente a ordem do índice

    // Realizar o processamento necessário neste ponto

    SB1->(DbSetOrder(nIndice)) // Restaura a ordem anterior

    RestArea(aAreaSB1)

    // Resultado esperado: A SB1 retorna à ordem de índice original.

Return
