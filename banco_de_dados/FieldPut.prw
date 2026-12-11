/*/{Protheus.doc}
Função: FieldPut()
Objetivo: Atribuir um conteúdo a um campo através de sua posição ordinal.
Sintaxe: ALIAS->(FieldPut(nCampo, xConteudo))
Parâmetros:
- nCampo: Posição ordinal do campo na estrutura da tabela.
- xConteudo: Conteúdo que será atribuído ao campo.
Retorno:
- Valor atribuído ao campo.
- Nil caso a posição do campo seja inválida.
Observações:
- Permite manipular campos sem utilizar diretamente seus nomes.
- Pode ser utilizada em conjunto com FieldPos().
- É a operação inversa de FieldGet().
- Sempre validar se a posição do campo é maior que zero.
- O conteúdo informado deve ser compatível com o tipo e tamanho do campo.
- O registro deve estar corretamente posicionado e bloqueado para alteração.
- Utilizar RecLock() e MsUnlock() para manipular registros do Protheus.
- Não utilizar em aliases de consultas SQL somente leitura.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Alterando dinamicamente um campo customizado
// --------------------------------------------------
User Function zFldPt01()
    Local nCampo   := 0
    Local cCampo   := "A2_X_CAMPO"
    Local xRetorno := Nil

    nCampo := SA2->(FieldPos(cCampo)) // Localiza a posição do campo

    If nCampo > 0

        If !SA2->(EoF()) .And. !SA2->(BoF()) .And. !SA2->(Deleted())

            If RecLock("SA2", .F.)
                xRetorno := SA2->(FieldPut(nCampo, "Texto Teste AAA"))

                SA2->(MsUnlock())

                MsgInfo("Conteúdo atribuído: " + cValToChar(xRetorno), "Atenção")
            Else
                MsgStop("Não foi possível bloquear o registro.", "Atenção")
            EndIf

        Else
            MsgAlert("Não existe um registro válido posicionado.", "Atenção")
        EndIf

    Else
        MsgAlert("Campo não encontrado.", "Atenção")
    EndIf

    // Resultado esperado: Campo A2_X_CAMPO atualizado para Texto Teste AAA, caso exista e a gravação seja bem-sucedida.

Return
