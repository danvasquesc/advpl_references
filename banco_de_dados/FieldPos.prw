/*/{Protheus.doc}
Função: FieldPos()
Objetivo: Obter a posição ordinal de um campo na estrutura de uma tabela.
Sintaxe: ALIAS->(FieldPos(cCampo))
Parâmetros:
- cCampo: Nome do campo que será localizado.
Retorno:
- Posição ordinal do campo encontrado.
- Retorna 0 caso o campo não exista no alias informado.
Observações:
- Permite verificar se determinado campo existe na estrutura de uma tabela.
- Pode ser utilizada em conjunto com FieldGet() e FieldPut().
- A posição retornada corresponde à estrutura do alias aberto.
- Não representa a posição do registro na tabela.
- Não garante que determinado campo esteja disponível em todos os ambientes.
- É útil para validar campos customizados antes de utilizá-los.
- O alias informado deve estar aberto.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Verificando a existência de um campo customizado
// --------------------------------------------------
User Function zFldPs01()
    Local cCampo := "A2_X_CAMPO"
    Local nPos   := 0

    nPos := SA2->(FieldPos(cCampo))

    If nPos > 0
        MsgInfo("Campo encontrado na posição " + cValToChar(nPos), "Atenção")
    Else
        MsgAlert("Campo não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Posição do campo customizado ou mensagem informando sua inexistência.

Return

// --------------------------------------------------
// Exemplo 2: Verificando e consultando um campo dinamicamente
// --------------------------------------------------
User Function zFldPs02()
    Local cCampo := "A2_NOME"
    Local nPos   := 0
    Local xValor := Nil

    nPos := SA2->(FieldPos(cCampo))

    If nPos > 0

        If !SA2->(EoF()) .And. !SA2->(BoF())
            xValor := SA2->(FieldGet(nPos))

            MsgInfo("Campo: " + cCampo + CRLF + ;
                    "Conteúdo: " + cValToChar(xValor), "Atenção")
        Else
            MsgAlert("Não existe um registro válido posicionado.", "Atenção")
        EndIf

    Else
        MsgAlert("Campo não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Conteúdo do campo A2_NOME do registro posicionado.

Return
