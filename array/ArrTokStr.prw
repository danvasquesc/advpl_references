// ==================================================
// Função: ArrTokStr()
// Objetivo: Converter os elementos de um array em texto.
// Sintaxe: ArrTokStr(aArray)
// Parâmetros:
//      aArray - Array que será convertido em texto.
// Retorno: String contendo os elementos do array separados por um delimitador.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Convertendo um array simples em texto
// ==================================================
User Function zArrTok01()
    Local aNomes := {"Dan", "Vasques", "Terminal"}
    Local cNomes := ""

    // Converte o array em uma string
    cNomes := ArrTokStr(aNomes)

    // Exibe o resultado
    MsgInfo(cNomes, "Atenção")
    // Resultado esperado:
    // Dan|Vasques|Terminal

Return

// ==================================================
// Exemplo 2: Convertendo uma matriz em texto
// ==================================================
User Function zArrTok02()
    Local aNomes := {}
    Local cNomes := ""

    // Adiciona nome e idade
    aAdd(aNomes, {"Dan",     "26"})
    aAdd(aNomes, {"João",    "60"})
    aAdd(aNomes, {"Terminal", "7"})

    // Converte o array multidimensional em uma string
    cNomes := ArrTokStr(aNomes)

    // Exibe o resultado
    MsgInfo(cNomes, "Atenção")
    // Resultado esperado:
    // {"Dan","26"}|{"João","60"}|{"Terminal","7"}

Return

// ==================================================
// Exemplo 3: Utilizando um delimitador personalizado
// ==================================================
User Function zArrTok03()
    Local aDados := {"Dan", "Vasques", "Terminal"}
    Local cDados := ""

    // Converte o array utilizando ponto e vírgula
    cDados := ArrTokStr(aDados, ";")

    // Exibe o resultado
    MsgInfo(cDados, "Atenção")
    // Resultado esperado:
    // Dan;Vasques;Terminal

Return

// Observações:
// - Converte os elementos de um array em uma string.
// - O delimitador padrão demonstrado é o caractere |.
// - Permite informar um delimitador personalizado.
// - Pode ser utilizada para geração de logs e textos.
// - Pode ser utilizada na formatação de listas de valores.
// - Não realiza automaticamente o tratamento de aspas ou caracteres especiais para consultas SQL.
// - Não deve ser considerada um serializador JSON.

// Referências:
// https://protheusadvpl.com.br/transformando-um-array-em-string-com-arrtokstr-em-advpl/
