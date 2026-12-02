// ==================================================
// Função: StrTokArr()
// Objetivo: Converter um texto em um array utilizando
//           caracteres delimitadores.
// Sintaxe: StrTokArr(cTexto, cSeparador)
// Parâmetros:
//      cTexto     - Texto que será separado.
//      cSeparador - Caractere ou caracteres delimitadores.
// Retorno: Array contendo os elementos do texto separado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Separando um texto por ponto e vírgula
// ==================================================

User Function zStrTok01()
    Local cExpressao := "Dan;Vasques;Terminal; ;Marilia;Teste;;"
    Local aDados    := {}
    Local cMsg      := ""
    Local nPos      := 0

    // Converte o texto em um array
    aDados := StrTokArr(cExpressao, ";")

    // Percorre os elementos retornados
    For nPos := 1 To Len(aDados)

        cMsg += "[" + cValToChar(nPos) + "] " + aDados[nPos] + CRLF

    Next

    MsgInfo("Quantidade: " + cValToChar(Len(aDados)) + CRLF + cMsg, "Atenção")

Return

// Resultado esperado:
// Quantidade: 6
// [1] Dan
// [2] Vasques
// [3] Terminal
// [4]
// [5] Marilia
// [6] Teste

// ==================================================
// Exemplo 2: Separando uma lista de códigos
// ==================================================
User Function zStrTok02()
    Local cCodigos := "000001,000002,000003"
    Local aCodigos := {}

    // Converte a lista de códigos em um array
    aCodigos := StrTokArr(cCodigos, ",")

    // Exibe o segundo código
    If Len(aCodigos) >= 2
        MsgInfo(aCodigos[2], "Atenção")
    EndIf
    // Resultado esperado:
    // Array: {"000001", "000002", "000003"}
    // Segundo elemento: 000002
Return

// Observações:
// - Converte um texto delimitado em um array.
// - Não preserva necessariamente posições vazias.
// - Cada caractere informado em cSeparador funciona como um delimitador independente.
// - Pode ser utilizada para tratar listas de códigos, parâmetros e conteúdos de arquivos de texto.
// - Não substitui um leitor CSV com tratamento de aspas.
// - Para preservar elementos vazios, avalie StrTokArr2() utilizando o terceiro parâmetro como .T.
// - Sempre valide o tamanho do array antes de acessar uma posição específica.

// Referências:
// https://tdn.totvs.com/display/tec/StrTokArr
