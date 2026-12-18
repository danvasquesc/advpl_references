/*/{Protheus.doc}
Função: X3Combo()
Objetivo: Obter a descrição correspondente a uma opção de um campo Combo.
Sintaxe: X3Combo(cCampo, cChave)
Parâmetros:
- cCampo: Nome do campo cadastrado no dicionário de dados.
- cChave: Código da opção que será pesquisada.
Retorno: Descrição correspondente à opção pesquisada.
Observações:
- Utiliza as opções de Combo cadastradas no dicionário de dados.
- Permite converter códigos armazenados nos campos em descrições compreensíveis.
- É útil na geração de relatórios, consultas, interfaces e mensagens.
- Evita definir manualmente descrições que já existem no dicionário.
- O resultado depende das opções cadastradas para o campo.
- Não confundir com GetSX3Cache(cCampo, "X3_CBOX"), que consulta a configuração do Combo.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Consultando a descrição de uma opção
// --------------------------------------------------
User Function zX3Cmb01()
    Local cTipo := ""

    cTipo := X3Combo("A1_PESSOA", "F")

    MsgInfo("Tipo: " + cTipo, "Atenção")

    // Resultado esperado: Descrição correspondente à opção F (Pessoa Física).

Return

// --------------------------------------------------
// Exemplo 2: Consultando diferentes opções de um Combo
// --------------------------------------------------
User Function zX3Cmb02()
    Local cFisica   := ""
    Local cJuridica := ""

    cFisica   := X3Combo("A1_PESSOA", "F")
    cJuridica := X3Combo("A1_PESSOA", "J")

    MsgInfo("F: " + cFisica + CRLF + ;
            "J: " + cJuridica, "Atenção")

    // Resultado esperado: Descrições das opções Pessoa Física e Pessoa Jurídica, conforme o dicionário.

Return

// --------------------------------------------------
// Exemplo 3: Consultando a opção do registro posicionado
// --------------------------------------------------
User Function zX3Cmb03()
    Local cTipo := ""

    If !SA1->(EoF()) .And. !SA1->(BoF()) .And. !SA1->(Deleted())

        cTipo := X3Combo("A1_PESSOA", SA1->A1_PESSOA)

        MsgInfo("Cliente: " + AllTrim(SA1->A1_NOME) + CRLF + ;
                "Código do tipo: " + SA1->A1_PESSOA + CRLF + ;
                "Descrição do tipo: " + cTipo, "Atenção")

    Else
        MsgAlert("Nenhum cliente válido posicionado!", "Atenção")
    EndIf

    // Resultado esperado: Nome do cliente e descrição correspondente ao conteúdo de A1_PESSOA.

Return
