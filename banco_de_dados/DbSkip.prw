/*/{Protheus.doc}
Função: DbSkip()
Objetivo: Movimentar o posicionamento entre os registros de um alias.
Sintaxe: ALIAS->(DbSkip(nRegistros))
Parâmetros:
- nRegistros: Quantidade de registros que serão avançados ou retrocedidos (opcional).
Retorno: Não possui.
Observações:
- Quando o parâmetro é omitido, avança um registro.
- Valores positivos avançam registros.
- Valores negativos retrocedem registros em aliases que permitem navegação reversa.
- A navegação considera a ordem de índice e os filtros ativos.
- Utilizar EoF() para verificar se atingiu o final dos registros.
- Utilizar BoF() para verificar se tentou ultrapassar o início dos registros.
- Em aliases de consultas SQL, normalmente é permitida apenas a navegação para frente.
- Pode ser utilizada em estruturas While para percorrer registros.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Avançando um registro
// --------------------------------------------------
User Function zDbSkp01()
    Local aAreaSB1 := SB1->(GetArea())

    SB1->(DbGoTop())

    If !SB1->(EoF())
        SB1->(DbSkip()) // Avança um registro
    EndIf

    If !SB1->(EoF())
        MsgInfo("Produto atual: " + AllTrim(SB1->B1_COD), "Atenção")
    Else
        MsgAlert("Fim dos registros.", "Atenção")
    EndIf

    RestArea(aAreaSB1)

    // Resultado esperado: Exibe o segundo produto disponível na navegação.

Return

// --------------------------------------------------
// Exemplo 2: Retrocedendo um registro
// --------------------------------------------------
User Function zDbSkp02()
    Local aAreaSB1 := SB1->(GetArea())

    SB1->(DbGoBottom())

    If !SB1->(EoF())
        SB1->(DbSkip(-1)) // Retrocede um registro
    EndIf

    If !SB1->(BoF()) .And. !SB1->(EoF())
        MsgInfo("Produto atual: " + AllTrim(SB1->B1_COD), "Atenção")
    Else
        MsgAlert("Não existe um registro anterior disponível.", "Atenção")
    EndIf

    RestArea(aAreaSB1)

    // Resultado esperado: Exibe o penúltimo produto disponível na navegação.

Return

// --------------------------------------------------
// Exemplo 3: Percorrendo registros de uma tabela
// --------------------------------------------------
User Function zDbSkp03()
    Local aAreaSB1 := SB1->(GetArea())
    Local nCont    := 0

    SB1->(DbGoTop())

    // Limita o processamento aos dez primeiros registros
    While !SB1->(EoF()) .And. nCont < 10

        ConOut("Código: " + AllTrim(SB1->B1_COD) + " - Descrição: " + AllTrim(SB1->B1_DESC))

        nCont++

        SB1->(DbSkip())

    EndDo

    RestArea(aAreaSB1)

    // Resultado esperado: Exibe até dez registros da tabela SB1 no console.

Return

// --------------------------------------------------
// Exemplo 4: Avançando vários registros
// --------------------------------------------------
User Function zDbSkp04()
    Local aAreaSB1 := SB1->(GetArea())

    SB1->(DbGoTop())

    If !SB1->(EoF())
        SB1->(DbSkip(5)) // Avança cinco registros
    EndIf

    If !SB1->(EoF())
        MsgInfo("Produto atual: " + AllTrim(SB1->B1_COD), "Atenção")
    Else
        MsgAlert("Fim dos registros.", "Atenção")
    EndIf

    RestArea(aAreaSB1)

    // Resultado esperado: Exibe o sexto registro disponível, caso exista.

Return
