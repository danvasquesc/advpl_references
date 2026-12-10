/*/{Protheus.doc}
Função: ArrTokStr()
Objetivo: Converter os elementos de um array em texto.
Sintaxe: ArrTokStr(aArray)
Parâmetros:
- aArray: Array que será convertido em texto.
Retorno: String contendo os elementos do array separados por um delimitador.
Observações:
- Converte os elementos de um array em uma string.
- O delimitador padrão demonstrado é o caractere |.
- Permite informar um delimitador personalizado.
- Pode ser utilizada para geração de logs e textos.
- Pode ser utilizada na formatação de listas de valores.
- Não realiza automaticamente o tratamento de aspas ou caracteres especiais para consultas SQL.
- Não deve ser considerada um serializador JSON.
Referências: https://protheusadvpl.com.br/transformando-um-array-em-string-com-arrtokstr-em-advpl/
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Convertendo um array simples em texto
// --------------------------------------------------
User Function zArrTok01()
    Local aNomes := {"Dan", "Vasques", "Advpl"}
    Local cNomes := ""

    cNomes := ArrTokStr(aNomes) // Converte o array em uma string

    MsgInfo(cNomes, "Atenção") // Exibe o resultado
    
    // Resultado esperado: Dan|Vasques|Advpl

Return

// --------------------------------------------------
// Exemplo 2: Convertendo uma matriz em texto
// --------------------------------------------------
User Function zArrTok02()
    Local aNomes := {}
    Local cNomes := ""

    // Adiciona nome e idade
    aAdd(aNomes, {"Dan",     "26"})
    aAdd(aNomes, {"João",    "60"})
    aAdd(aNomes, {"Advpl", "7"})

    cNomes := ArrTokStr(aNomes) // Converte o array multidimensional em uma string

    MsgInfo(cNomes, "Atenção") // Exibe o resultado

    // Resultado esperado: {"Dan","26"}|{"João","60"}|{"Advpl","7"}

Return

// --------------------------------------------------
// Exemplo 3: Utilizando um delimitador personalizado
// --------------------------------------------------
User Function zArrTok03()
    Local aDados := {"Dan", "Vasques", "Advpl"}
    Local cDados := ""

    cDados := ArrTokStr(aDados, ";") // Converte o array utilizando ponto e vírgula

    MsgInfo(cDados, "Atenção") // Exibe o resultado
    
    // Resultado esperado: Dan;Vasques;Advpl

Return
