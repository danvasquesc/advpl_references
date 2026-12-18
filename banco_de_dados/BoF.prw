/*/{Protheus.doc}
Função: BoF()
Objetivo: Verificar se a navegação de um alias atingiu o limite inicial dos registros.
Sintaxe: ALIAS->(BoF())
Retorno:
- .T. quando a navegação atinge a condição de início dos registros.
- .F. quando essa condição não foi atingida.
Observações:
- BoF significa Beginning Of File.
- Estar posicionado no primeiro registro válido não significa necessariamente que BoF() retornará .T.
- A condição de início pode ser atingida ao executar DbSkip(-1) no primeiro registro.
- Pode ser utilizada em estruturas While para realizar navegação reversa.
- DbGoBottom() posiciona no último registro disponível.
- DbSkip(-1) retrocede um registro.
- Considera a ordem de índice e os filtros ativos.
- Em tabelas vazias, considerar também o retorno de EoF().
- Não confundir com EoF(), que verifica o limite final dos registros.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Verificando a condição de início da tabela
// --------------------------------------------------
User Function zBof01()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())

    SB1->(DbGoTop())

    If !SB1->(EoF())

        SB1->(DbSkip(-1)) // Tenta retroceder além do primeiro registro

        If SB1->(BoF())
            MsgInfo("Início dos registros atingido.", "Atenção")
        Else
            MsgInfo("Início dos registros não atingido.", "Atenção")
        EndIf

    Else
        MsgAlert("Não foram encontrados registros.", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: BoF() retorna .T. após tentar retroceder além do primeiro registro.

Return

// --------------------------------------------------
// Exemplo 2: Percorrendo os registros de forma reversa
// --------------------------------------------------
User Function zBof02()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local nTotal   := 0

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código
    SB1->(DbGoBottom())  // Posiciona no último registro

    While !SB1->(BoF()) .And. !SB1->(EoF())

        If !SB1->(Deleted())
            nTotal++
        EndIf

        SB1->(DbSkip(-1)) // Retrocede para o registro anterior

    EndDo

    MsgInfo("Foram processados " + cValToChar(nTotal) + " registros.", "Atenção")

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Quantidade de registros não excluídos percorridos em ordem reversa.

Return
