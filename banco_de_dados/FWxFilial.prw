/*/{Protheus.doc}
Função: FWxFilial()
Objetivo: Obter o código da filial de acordo com o compartilhamento da tabela.
Sintaxe: FWxFilial(cAlias)
Parâmetros:
- cAlias: Alias da tabela cadastrada no dicionário de dados.
Retorno: Código da filial em formato caractere, conforme o compartilhamento da tabela.
Observações:
- Considera o compartilhamento da tabela definido no dicionário de dados.
- Considera o contexto de empresa, unidade de negócio e filial do ambiente.
- Pode retornar espaços em branco quando a tabela é compartilhada.
- O tamanho do retorno depende da configuração do ambiente.
- É utilizada frequentemente na composição de chaves para DbSeek() e Posicione().
- Também é utilizada na construção de consultas SQL.
- Evitar informar códigos de filial fixos quando a rotina deve respeitar o compartilhamento.
- Não altera a filial do ambiente em execução.
- Não substitui as validações de acesso do usuário às filiais.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Obtendo a filial da tabela de produtos
// --------------------------------------------------
User Function zFWFil01()
    Local cFilSB1 := ""

    cFilSB1 := FWxFilial("SB1")

    MsgInfo("Filial da SB1: [" + cFilSB1 + "]", "Atenção")

    // Resultado esperado: Código da filial ou espaços em branco, conforme o compartilhamento da SB1.

Return

// --------------------------------------------------
// Exemplo 2: Obtendo a filial da tabela de fornecedores
// --------------------------------------------------
User Function zFWFil02()
    Local cFilSA2 := ""

    cFilSA2 := FWxFilial("SA2")

    MsgInfo("Filial da SA2: [" + cFilSA2 + "]", "Atenção")

    // Resultado esperado: Código da filial conforme o compartilhamento da SA2.

Return

// --------------------------------------------------
// Exemplo 3: Utilizando FWxFilial() em uma pesquisa
// --------------------------------------------------
User Function zFWFil03()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cCodigo  := "000324"

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código

    If SB1->(DbSeek(FWxFilial("SB1") + PadR(cCodigo, TamSX3("B1_COD")[1])))

        If AllTrim(SB1->B1_COD) == cCodigo .And. !SB1->(Deleted())
            MsgInfo("Descrição: " + AllTrim(SB1->B1_DESC), "Atenção")
        Else
            MsgAlert("Produto não encontrado!", "Atenção")
        EndIf

    Else
        MsgAlert("Produto não encontrado!", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Descrição do produto localizado conforme o compartilhamento da SB1.

Return

// --------------------------------------------------
// Exemplo 4: Utilizando FWxFilial() em uma consulta SQL
// --------------------------------------------------
User Function zFWFil04()
    Local cQuery := ""

    cQuery := " SELECT B1_COD, B1_DESC " + CRLF
    cQuery += " FROM " + RetSQLName("SB1")  + " SB1 " + CRLF
    cQuery += " WHERE B1_FILIAL = '" + FWxFilial("SB1") + "' " + CRLF
    cQuery += " AND D_E_L_E_T_ = ' ' "

    ConOut(cQuery)

    // Resultado esperado: Consulta SQL montada com o código de filial correspondente à SB1.

Return
