/*/{Protheus.doc}
Função: EoF()
Objetivo: Verificar se o alias está posicionado após o último registro disponível.
Sintaxe: ALIAS->(EoF())
Parâmetros: Não possui.
Retorno:
- .T. quando o alias está no final dos registros.
- .F. quando ainda existem registros disponíveis na navegação.
Observações:
- EoF significa End Of File.
- É utilizada frequentemente em estruturas While.
- Pode ser utilizada em tabelas físicas e aliases de consultas SQL.
- Em um alias vazio, normalmente retorna .T.
- Utilizar DbGoTop() para posicionar no primeiro registro de uma tabela navegável.
- Utilizar DbSkip() para avançar entre os registros.
- Não confundir com BoF(), que verifica o início da navegação.
- Evitar acessar campos após atingir o final dos registros.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Verificando se o alias possui registros
// --------------------------------------------------
User Function zEof01()
    Local aAreaSB1 := SB1->(GetArea())

    SB1->(DbGoTop())

    If SB1->(EoF())
        MsgAlert("Não foram encontrados registros.", "Atenção")
    Else
        MsgInfo("Existem registros disponíveis.", "Atenção")
    EndIf

    RestArea(aAreaSB1)

    // Resultado esperado: Mensagem indicando se existem registros disponíveis.

Return

// --------------------------------------------------
// Exemplo 2: Percorrendo registros de um alias
// --------------------------------------------------
User Function zEof02()
    Local aAreaSB1 := SB1->(GetArea())
    Local nCont    := 0

    SB1->(DbGoTop())

    // Limita o exemplo aos dez primeiros registros
    While !SB1->(EoF()) .And. nCont < 10

        If !SB1->(Deleted())
            ConOut("Produto: " + AllTrim(SB1->B1_COD))
        EndIf

        nCont++

        SB1->(DbSkip()) // Avança para o próximo registro

    EndDo

    RestArea(aAreaSB1)

    // Resultado esperado: Exibe os produtos não excluídos entre os dez primeiros registros percorridos.

Return
