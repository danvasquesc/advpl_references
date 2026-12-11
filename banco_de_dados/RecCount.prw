/*/{Protheus.doc}
Função: RecCount()
Objetivo: Consultar a quantidade física de registros de uma tabela.
Sintaxe: ALIAS->(RecCount())
Parâmetros: Não possui.
Retorno: Valor numérico, conforme o comportamento do RDD utilizado.
Observações:
- RecCount() é considerada uma função legada.
- LastRec() é a alternativa indicada pela TOTVS.
- O alias informado deve estar aberto.
- Pode considerar registros excluídos logicamente.
- Não representa necessariamente a quantidade de registros ativos.
- Não utilizar para gerar códigos sequenciais.
- Para contar registros ativos, utilizar uma consulta SQL com COUNT(*).
- Nas consultas SQL, considerar a filial e o campo D_E_L_E_T_.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Obtendo a quantidade de registros da SB1
// --------------------------------------------------
User Function zRecCt01()
    Local nTotRec := 0

    nTotRec := SB1->(RecCount())

    MsgInfo("Total de registros físicos: " + cValToChar(nTotRec), "Atenção")

    // Resultado esperado: Total físico de registros informado pelo RDD.

Return

// --------------------------------------------------
// Exemplo 2: Utilizando LastRec() como alternativa
// --------------------------------------------------
User Function zRecCt02()
    Local nUltRec := 0

    nUltRec := SB1->(LastRec()) // Obtém o número do último registro físico

    MsgInfo("Último registro físico: " + cValToChar(nUltRec), "Atenção")

    // Resultado esperado: Número do último registro físico informado pelo RDD.

Return
