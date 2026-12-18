/*/{Protheus.doc}
Função: RestArea()
Objetivo: Restaurar o estado de uma área de trabalho previamente armazenado pela função GetArea().
Sintaxe: RestArea(aArea)
Parâmetros:
- aArea: Array contendo as informações da área de trabalho capturadas por GetArea().
Observações:
- Trabalha em conjunto com GetArea().
- Restaura o alias, a ordem de índice e o posicionamento do registro (RecNo).
- Recomenda-se restaurar as áreas na ordem inversa da captura.
- Preserva o contexto da rotina que realizou a chamada.
- A área de trabalho armazenada deve permanecer aberta.
- Não restaura alterações realizadas nos campos ou registros da tabela.
- Não restaura filtros ou outras configurações que não foram armazenadas por GetArea().
- Não substitui o controle de transações do banco de dados.
- Avaliar também FWRestArea(), utilizada em conjunto com FWGetArea().
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Restaurando a área de trabalho atual
// --------------------------------------------------
User Function zRestA01()
    Local aArea := GetArea()

    MsgInfo("Alias: " + aArea[1] + CRLF + ;
            "Índice: " + cValToChar(aArea[2]) + CRLF + ;
            "RecNo: " + cValToChar(aArea[3]), "Atenção")

    // Realizar o processamento necessário neste ponto

    RestArea(aArea) // Restaura a área de trabalho original

    // Resultado esperado: Alias, índice e RecNo restaurados conforme o estado capturado.

Return

// --------------------------------------------------
// Exemplo 2: Restaurando duas áreas de trabalho
// --------------------------------------------------
User Function zRestA02()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código
    SB1->(DbGoTop())

    If !SB1->(EoF())
        MsgInfo("Produto: " + AllTrim(SB1->B1_COD), "Atenção")
    EndIf

    RestArea(aAreaSB1) // Restaura o estado original da SB1
    RestArea(aArea)    // Restaura a área inicialmente selecionada

    // Resultado esperado: As duas áreas retornam aos estados anteriores ao processamento.

Return

// --------------------------------------------------
// Exemplo 3: Restaurando múltiplas áreas de trabalho
// --------------------------------------------------
User Function zRestA03()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local aAreaSA1 := SA1->(GetArea())
    Local aAreaSA2 := SA2->(GetArea())

    SB1->(DbSetOrder(1))
    SB1->(DbGoTop())

    SA1->(DbSetOrder(1))
    SA1->(DbGoTop())

    SA2->(DbSetOrder(1))
    SA2->(DbGoTop())

    // Realizar o processamento envolvendo as tabelas neste ponto

    // Restaura as áreas na ordem inversa da captura
    RestArea(aAreaSA2)
    RestArea(aAreaSA1)
    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Todas as áreas retornam aos respectivos índices e posicionamentos originais.

Return
