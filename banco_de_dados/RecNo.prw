/*/{Protheus.doc}
Função: RecNo()
Objetivo: Obter o número do registro atual de uma tabela.
Sintaxe: ALIAS->(RecNo())
Parâmetros: Não possui.
Retorno: Número do registro atual da área de trabalho.
Observações:
- Em tabelas SQL do Protheus, está associado ao campo R_E_C_N_O_.
- Pode ser utilizada em conjunto com DbGoTo().
- Não representa a quantidade de registros da tabela.
- Não deve ser utilizada como chave de negócio.
- O alias informado deve estar aberto.
- Verificar EoF() e BoF() antes de utilizar o retorno.
- Para preservar também o alias e o índice, utilizar GetArea() e RestArea().
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Obtendo o RecNo do registro atual
// --------------------------------------------------
User Function zRecNo01()
    Local nRecNo := 0

    If !SB1->(EoF()) .And. !SB1->(BoF())
        nRecNo := SB1->(RecNo()) // Obtém o número do registro atual

        MsgInfo("RecNo: " + cValToChar(nRecNo), "Atenção")
    EndIf

    // Resultado esperado: Número do registro atual da tabela SB1.

Return

// --------------------------------------------------
// Exemplo 2: Salvando e restaurando a posição do registro
// --------------------------------------------------
User Function zRecNo02()
    Local nRecNo := 0

    If !SB1->(EoF()) .And. !SB1->(BoF())
        nRecNo := SB1->(RecNo()) // Armazena o RecNo atual

        SB1->(DbSkip()) // Avança para o próximo registro

        SB1->(DbGoTo(nRecNo)) // Retorna ao registro original
    EndIf

    // Resultado esperado: A tabela retorna ao registro anteriormente posicionado.

Return
