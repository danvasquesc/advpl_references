/*/{Protheus.doc}
Função: FieldGet()
Objetivo: Obter o conteúdo de um campo através de sua posição ordinal.
Sintaxe: ALIAS->(FieldGet(nPosicao))
Parâmetros:
- nPosicao: Posição ordinal do campo na estrutura da tabela.
Retorno: Conteúdo do campo, conforme seu tipo de dado.
Observações:
- Permite consultar campos dinamicamente através de suas posições.
- É a operação inversa de FieldPut().
- Pode ser utilizada em conjunto com FieldPos().
- Sempre validar se a posição do campo é válida.
- Posições inválidas podem retornar Nil.
- O registro deve estar corretamente posicionado.
- A posição dos campos pode variar entre tabelas e ambientes.
- Recomenda-se utilizar FieldPos() em vez de posições fixas quando o nome do campo é conhecido.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando o primeiro campo da tabela
// --------------------------------------------------
User Function zFldGt01()
    Local nPos   := 1
    Local xValor := Nil

    If !SA2->(EoF()) .And. !SA2->(BoF())

        If nPos <= SA2->(FCount())
            xValor := SA2->(FieldGet(nPos))

            MsgInfo("Campo: " + SA2->(FieldName(nPos)) + CRLF + ;
                    "Conteúdo: " + cValToChar(xValor), "Atenção")
        EndIf

    EndIf

    // Resultado esperado: Nome e conteúdo do primeiro campo da tabela SA2.

Return

// --------------------------------------------------
// Exemplo 2: Consultando um campo através do nome
// --------------------------------------------------
User Function zFldGt02()
    Local cCampo := "A2_NOME"
    Local nPos   := 0
    Local xValor := Nil

    nPos := SA2->(FieldPos(cCampo)) // Localiza a posição do campo

    If nPos > 0 .And. !SA2->(EoF()) .And. !SA2->(BoF())
        xValor := SA2->(FieldGet(nPos))

        MsgInfo("Nome do fornecedor: " + cValToChar(xValor), "Atenção")
    Else
        MsgAlert("Campo ou registro não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Nome do fornecedor atualmente posicionado.

Return

// --------------------------------------------------
// Exemplo 3: Percorrendo todos os campos de um registro
// --------------------------------------------------
User Function zFldGt03()
    Local nI     := 0
    Local nTotal := SA2->(FCount())
    Local cCampo := ""
    Local xValor := Nil

    If !SA2->(EoF()) .And. !SA2->(BoF())

        For nI := 1 To nTotal
            cCampo := SA2->(FieldName(nI))
            xValor := SA2->(FieldGet(nI))

            ConOut(cCampo + ": " + cValToChar(xValor))
        Next

    EndIf

    // Resultado esperado: Nome e conteúdo de todos os campos do registro no console.

Return
