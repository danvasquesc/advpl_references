/*/{Protheus.doc}
Função: GetNextAlias()
Objetivo: Gerar um identificador sequencial para utilização como alias auxiliar.
Sintaxe: GetNextAlias()
Retorno: Identificador sequencial em formato caractere.
Observações:
- Utiliza um contador mantido por thread.
- O contador é incrementado a cada chamada da função.
- A sequência possui seis caracteres numéricos.
- Ao atingir o limite de 999999, a sequência retorna para 000001.
- Recomendada para aliases de consultas SQL e tabelas temporárias.
- Reduz a possibilidade de conflitos causados pela utilização de aliases fixos.
- Não abre uma área de trabalho automaticamente.
- Não realiza a criação de tabelas ou arquivos.
- Não garante unicidade global entre diferentes threads.
- Utilizar Select(cAlias) para verificar se um alias está aberto.
- Sempre fechar os aliases auxiliares após finalizar sua utilização.
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Gerando um alias para uma consulta SQL
// --------------------------------------------------
User Function zNxtAls1()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()
    Local cQuery := ""

    // Monta a consulta SQL
    cQuery := " SELECT BM_GRUPO, BM_DESC " + CRLF
    cQuery += " FROM " + RetSQLName("SBM") + " SBM " + CRLF
    cQuery += " WHERE BM_FILIAL = '" + FWxFilial("SBM") + "' " + CRLF
    cQuery += " AND SBM.D_E_L_E_T_ = ' ' " + CRLF

    cQuery := ChangeQuery(cQuery)

    DbUseArea(.T., "TOPCONN", TCGenQry(Nil, Nil, cQuery), cAlias, .T., .T.)

    If !(cAlias)->(EoF())
        MsgInfo("O alias [" + cAlias + "] possui dados!", "Atenção")
    Else
        MsgAlert("Nenhum registro encontrado.", "Atenção")
    EndIf

    (cAlias)->(DbCloseArea()) // Fecha o alias auxiliar

    RestArea(aArea)

    // Resultado esperado: Consulta SQL executada utilizando um alias gerado dinamicamente.

Return

// --------------------------------------------------
// Exemplo 2: Gerando diferentes aliases
// --------------------------------------------------
User Function zNxtAls2()
    Local cAlias01 := GetNextAlias()
    Local cAlias02 := GetNextAlias()
    Local cAlias03 := GetNextAlias()

    MsgInfo("Alias 1: " + cAlias01 + CRLF + ;
            "Alias 2: " + cAlias02 + CRLF + ;
            "Alias 3: " + cAlias03, "Atenção")

    // Resultado esperado: Três identificadores sequenciais distintos, como 000001, 000002 e 000003.

Return

// --------------------------------------------------
// Exemplo 3: Utilizando um alias com Embedded SQL
// --------------------------------------------------
User Function zNxtAls3()
    Local aArea  := GetArea()
    Local cAlias := GetNextAlias()

    BeginSql Alias cAlias
        SELECT
            B1_COD,
            B1_DESC
        FROM
            %table:SB1% SB1
        WHERE
            B1_FILIAL = %xFilial:SB1%
            AND SB1.%notDel%
    EndSql

    If !(cAlias)->(EoF())

        MsgInfo("Alias: " + cAlias + CRLF + ;
                "Produto: " + AllTrim((cAlias)->B1_COD) + CRLF + ;
                "Descrição: " + AllTrim((cAlias)->B1_DESC), "Atenção")

    Else
        MsgAlert("Nenhum produto encontrado.", "Atenção")
    EndIf

    (cAlias)->(DbCloseArea())

    RestArea(aArea)

    // Resultado esperado: Consulta Embedded SQL executada utilizando um alias dinâmico.

Return
