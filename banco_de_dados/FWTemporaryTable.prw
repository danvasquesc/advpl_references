/*/{Protheus.doc}
Classe: FWTemporaryTable()
Objetivo: Criar e manipular tabelas temporárias no banco de dados.
Sintaxe: FWTemporaryTable():New(cAlias, aFields)
Parâmetros:
- cAlias: Alias utilizado pela tabela temporária (opcional).
- aFields: Array contendo a estrutura dos campos (opcional).
Retorno: Objeto da classe FWTemporaryTable.
Métodos:
- SetFields(aFields): Define a estrutura dos campos.
- AddIndex(cNome, aCampos): Adiciona um índice à tabela.
- Create(): Efetua a criação da tabela temporária.
- GetAlias(): Retorna o alias utilizado pela tabela.
- GetRealName(): Retorna o nome físico da tabela no banco de dados.
- Delete(): Exclui a tabela temporária e fecha seu alias.
Observações:
- A estrutura de cada campo segue o formato {Nome, Tipo, Tamanho, Decimais}.
- Os campos e índices devem ser definidos antes de Create().
- O nome do índice deve possuir no máximo dois caracteres.
- Utilizar GetNextAlias() para evitar conflitos entre aliases.
- A tabela temporária é destinada à utilização na thread que a criou.
- Permite inclusão, alteração, exclusão e consulta de registros.
- Utilizar RecLock() e MsUnlock() para manipular os registros.
- Sempre garantir a execução de Delete() ao finalizar o processamento, inclusive no tratamento de erros.
- Recomendada como alternativa à criação de arquivos temporários com CriaTrab().
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Criando uma tabela temporária com três campos
// --------------------------------------------------
User Function zTmpTb01()
    Local aArea      := GetArea()
    Local aFields    := {}
    Local cAlias     := GetNextAlias()
    Local oTempTable := Nil

    // Define a estrutura da tabela temporária
    aAdd(aFields, {"NOME",    "C", 50, 0})
    aAdd(aFields, {"VALOR",   "N",  8, 2})
    aAdd(aFields, {"EMISSAO", "D",  8, 0})

    oTempTable := FWTemporaryTable():New(cAlias)
    oTempTable:SetFields(aFields)
    oTempTable:Create()

    cAlias := oTempTable:GetAlias()

    // Inclui um registro na tabela temporária
    If RecLock(cAlias, .T.)
        (cAlias)->NOME    := "Dan Vasques"
        (cAlias)->VALOR   := 150.50
        (cAlias)->EMISSAO := Date()

        (cAlias)->(MsUnlock())
    Else
        MsgAlert("Não foi possível incluir o registro.", "Atenção")
    EndIf

    (cAlias)->(DbGoTop())

    If !(cAlias)->(EoF())
        MsgInfo("Nome: " + AllTrim((cAlias)->NOME) + CRLF + ;
                "Valor: " + cValToChar((cAlias)->VALOR) + CRLF + ;
                "Emissão: " + DToC((cAlias)->EMISSAO), "Atenção")
    EndIf

    oTempTable:Delete() // Exclui a tabela temporária e fecha o alias

    RestArea(aArea)

    // Resultado esperado: Exibe Dan Vasques, valor 150.50 e a data atual.

Return

// --------------------------------------------------
// Exemplo 2: Criando uma tabela temporária com índice
// --------------------------------------------------
User Function zTmpTb02()
    Local aArea      := GetArea()
    Local aFields    := {}
    Local cAlias     := GetNextAlias()
    Local oTempTable := Nil

    // Define os campos da tabela
    aAdd(aFields, {"FILIAL",  "C",  2, 0})
    aAdd(aFields, {"NOME",    "C", 50, 0})
    aAdd(aFields, {"VALOR",   "N",  8, 2})
    aAdd(aFields, {"EMISSAO", "D",  8, 0})

    oTempTable := FWTemporaryTable():New(cAlias)
    oTempTable:SetFields(aFields)

    oTempTable:AddIndex("01", {"FILIAL", "NOME"}) // Cria o índice composto

    oTempTable:Create()

    cAlias := oTempTable:GetAlias()

    // Inclui um registro
    If RecLock(cAlias, .T.)
        (cAlias)->FILIAL  := "01"
        (cAlias)->NOME    := "Dan"
        (cAlias)->VALOR   := 250.00
        (cAlias)->EMISSAO := Date()

        (cAlias)->(MsUnlock())
    EndIf

    (cAlias)->(DbSetOrder(1))

    // Pesquisa utilizando o índice Filial + Nome
    If (cAlias)->(DbSeek("01" + PadR("Dan", 50)))
        MsgInfo("Nome: " + AllTrim((cAlias)->NOME) + CRLF + ;
                "Valor: " + cValToChar((cAlias)->VALOR), "Atenção")
    Else
        MsgAlert("Registro não encontrado.", "Atenção")
    EndIf

    oTempTable:Delete()

    RestArea(aArea)

    // Resultado esperado: Registro da filial 01, nome Dan e valor 250.00.

Return
