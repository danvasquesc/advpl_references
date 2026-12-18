/*/{Protheus.doc}
Função: DbEval()
Objetivo: Executar um bloco de código para cada registro de uma tabela, conforme as condições informadas.
Sintaxe: ALIAS->(DbEval(bBloco, bFor, bWhile, nQuantidade, nRegistro, lRestante))
Parâmetros:
- bBloco: Bloco de código que será executado para cada registro processado.
- bFor: Condição que determina quais registros serão processados (opcional).
- bWhile: Condição que determina até quando os registros serão processados (opcional).
- nQuantidade: Quantidade de registros que serão percorridos (opcional).
- nRegistro: Número de um registro específico que será processado (opcional).
- lRestante: Indica se o processamento deve considerar os registros restantes a partir da posição atual (opcional).
Retorno: Nil.
Observações:
- Pode substituir estruturas While utilizadas para percorrer registros.
- O bloco bFor seleciona os registros que atendem à condição.
- O bloco bWhile interrompe o processamento quando a condição se torna falsa.
- Considera a ordem de índice e os filtros ativos da tabela.
- O tratamento de registros excluídos depende dos filtros e das condições utilizadas.
- Não é necessário utilizar DbSkip() dentro do bloco de código.
- Pode alterar o posicionamento do registro durante o processamento.
- Utilizar GetArea() e RestArea() para preservar as áreas de trabalho.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Contando registros utilizando bWhile
// --------------------------------------------------
User Function zDbEval1()
    Local aArea     := GetArea()
    Local aAreaSX5  := SX5->(GetArea())
    Local cFilial   := FWxFilial("SX5")
    Local cTabela   := "00"
    Local nCont     := 0
    Local cMsg      := ""
    Local bBloco    := Nil
    Local bEnquanto := Nil

    DbSelectArea("SX5")
    SX5->(DbSetOrder(1)) // Filial + Tabela + Chave

    If SX5->(DbSeek(cFilial + cTabela))

        bBloco := {|| nCont++, cMsg += AllTrim(SX5->X5_CHAVE) + CRLF}

        bEnquanto := {|| SX5->X5_FILIAL == cFilial .And. SX5->X5_TABELA == cTabela}

        SX5->(DbEval(bBloco, Nil, bEnquanto))

        MsgInfo("Foram processados " + cValToChar(nCont) + " registros:" + CRLF + cMsg, "Atenção")
    Else
        MsgAlert("Tabela não encontrada.", "Atenção")
    EndIf

    RestArea(aAreaSX5)
    RestArea(aArea)

    // Resultado esperado: Quantidade de registros percorridos e respectivas chaves da tabela 00.

Return

// --------------------------------------------------
// Exemplo 2: Contando registros utilizando bFor
// --------------------------------------------------
User Function zDbEval2()
    Local aArea    := GetArea()
    Local aAreaSX5 := SX5->(GetArea())
    Local cFilial  := FWxFilial("SX5")
    Local nCont    := 0
    Local bBloco   := Nil
    Local bFor     := Nil

    DbSelectArea("SX5")
    SX5->(DbSetOrder(1))
    SX5->(DbGoTop())

    bBloco := {|| nCont++}

    bFor := {|| SX5->X5_FILIAL == cFilial .And. ;
                SX5->X5_TABELA == "00" .And. ;
                !SX5->(Deleted())}

    SX5->(DbEval(bBloco, bFor))

    MsgInfo("Total de registros ativos: " + cValToChar(nCont), "Atenção")

    RestArea(aAreaSX5)
    RestArea(aArea)

    // Resultado esperado: Quantidade de registros não excluídos da tabela 00, considerando os filtros ativos.

Return

// --------------------------------------------------
// Exemplo 3: Armazenando registros em um array
// --------------------------------------------------
User Function zDbEval3()
    Local aArea     := GetArea()
    Local aAreaSX5  := SX5->(GetArea())
    Local aDados    := {}
    Local cFilial   := FWxFilial("SX5")
    Local bBloco    := Nil
    Local bEnquanto := Nil

    DbSelectArea("SX5")
    SX5->(DbSetOrder(1))

    If SX5->(DbSeek(cFilial + "00"))

        bBloco := {|| aAdd(aDados, {AllTrim(SX5->X5_CHAVE), AllTrim(SX5->X5_DESCRI)})}

        bEnquanto := {|| SX5->X5_FILIAL == cFilial .And. SX5->X5_TABELA == "00"}

        SX5->(DbEval(bBloco, Nil, bEnquanto))

    EndIf

    VarInfo("aDados", aDados)

    RestArea(aAreaSX5)
    RestArea(aArea)

    // Resultado esperado: Array contendo as chaves e descrições dos registros percorridos da tabela 00.

Return
