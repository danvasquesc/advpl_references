/*/{Protheus.doc}
Função: GetArea()
Objetivo: Armazenar o estado atual de uma área de trabalho para posterior restauração.
Sintaxe: GetArea() ou ALIAS->(GetArea())
Retorno: Array contendo três elementos.
- [1]: Nome do alias.
- [2]: Ordem de índice utilizada.
- [3]: Número do registro atual (RecNo).
Observações:
- Trabalha em conjunto com RestArea().
- Permite preservar o contexto das áreas de trabalho durante um processamento.
- Quando utilizada sem alias, captura a área de trabalho atualmente selecionada.
- Quando utilizada com um alias, captura o estado da área correspondente.
- Recomenda-se armazenar as áreas que terão seus posicionamentos alterados.
- Restaurar as áreas preferencialmente na ordem inversa da captura.
- Não realiza backup dos registros ou dos conteúdos dos campos.
- Não substitui o controle de transações.
- Avaliar também FWGetArea(), disponibilizada pelo Framework Protheus.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Capturando informações da área atual
// --------------------------------------------------
User Function zGetAr01()
    Local aArea := GetArea()

    MsgInfo("Alias: " + aArea[1] + CRLF + ;
            "Índice: " + cValToChar(aArea[2]) + CRLF + ;
            "RecNo: " + cValToChar(aArea[3]), "Atenção")

    // Resultado esperado: Nome do alias, índice e RecNo da área atual.

Return

// --------------------------------------------------
// Exemplo 2: Preservando e restaurando duas áreas
// --------------------------------------------------
User Function zGetAr02()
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

    // Resultado esperado: As áreas retornam aos respectivos estados anteriores ao processamento.

Return

// --------------------------------------------------
// Exemplo 3: Preservando múltiplas áreas de trabalho
// --------------------------------------------------
User Function zGetAr03()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local aAreaSA1 := SA1->(GetArea())
    Local aAreaSA2 := SA2->(GetArea())

    SB1->(DbSetOrder(1))
    SA1->(DbSetOrder(1))
    SA2->(DbSetOrder(1))

    // Realizar o processamento envolvendo as tabelas neste ponto

    RestArea(aAreaSA2)
    RestArea(aAreaSA1)
    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Todas as áreas são restauradas na ordem inversa da captura.

Return
