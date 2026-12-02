// ==================================================
// Função: Separa()
// Objetivo: Converter um texto delimitado em um array.
// Sintaxe: Separa(cTexto, cSeparador, lConsideraVazios)
// Parâmetros:
//      cTexto           - Texto que será separado.
//      cSeparador       - Caractere utilizado como delimitador.
//      lConsideraVazios - Indica se posições vazias devem ser consideradas.
// Retorno: Array contendo os elementos do texto separado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Separando e considerando posições vazias
// ==================================================
User Function zSepara01()
    Local cExpressao := "Dan;Vasques;Terminal; ;Marilia;Teste;;"
    Local aDados    := {}
    Local cMsg      := ""
    Local nPos      := 0

    // Separa o texto considerando posições vazias
    aDados := Separa(cExpressao, ";", .T.)

    // Percorre os elementos retornados
    For nPos := 1 To Len(aDados)

        cMsg += "[" + cValToChar(nPos) + "] " + aDados[nPos] + CRLF

    Next

    MsgInfo("Quantidade: " + cValToChar(Len(aDados)) + CRLF + cMsg, "Atenção")
    // Resultado esperado:
    // Quantidade: 8
    // [1] Dan
    // [2] Vasques
    // [3] Terminal
    // [4]
    // [5] Marilia
    // [6] Teste
    // [7]
    // [8]

Return

// ==================================================
// Exemplo 2: Separando sem considerar posições vazias
// ==================================================
User Function zSepara02()
    Local cExpressao := "Dan;Vasques;Terminal; ;Marilia;Teste;;"
    Local aDados    := {}
    Local cMsg      := ""
    Local nPos      := 0

    // Separa o texto desconsiderando posições vazias
    aDados := Separa(cExpressao, ";", .F.)

    // Percorre os elementos retornados
    For nPos := 1 To Len(aDados)

        cMsg += "[" + cValToChar(nPos) + "] " + aDados[nPos] + CRLF

    Next

    MsgInfo("Quantidade: " + cValToChar(Len(aDados)) + CRLF + cMsg, "Atenção")
    // Resultado esperado:
    // Quantidade: 6
    // [1] Dan
    // [2] Vasques
    // [3] Terminal
    // [4]
    // [5] Marilia
    // [6] Teste

Return

// Observações:
// - Converte uma string delimitada em um array.
// - Permite controlar o tratamento de posições vazias.
// - Pode ser utilizada na importação de arquivos TXT e CSV.
// - Um campo contendo espaço não é necessariamente equivalente a uma string de comprimento zero.
// - Utilize AllTrim() caso seja necessário remover espaços.
// - Valide a quantidade de elementos antes de acessar posições específicas do array.
// - Avalie também StrTokArr() e StrTokArr2().
