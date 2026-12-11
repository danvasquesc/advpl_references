/*/{Protheus.doc}
Função: CriaTrab()
Objetivo: Gerar um nome de arquivo de trabalho ou criar uma tabela temporária.
Sintaxe: CriaTrab(aEstrutura, lCriaArquivo)
Parâmetros:
- aEstrutura: Array contendo a estrutura dos campos da tabela.
- lCriaArquivo: .T. para criar o arquivo ou .F. para gerar somente o nome.
Retorno: Nome do arquivo de trabalho gerado.
Observações:
- A estrutura dos campos segue o formato {Nome, Tipo, Tamanho, Decimais}.
- Pode ser utilizada em conjunto com DbUseArea() para abrir o arquivo criado.
- É considerada uma função legada.
- Para novas tabelas temporárias, recomenda-se utilizar FWTemporaryTable().
- Para gerar aliases auxiliares, recomenda-se utilizar GetNextAlias().
- O RDD utilizado deve ser compatível com o formato do arquivo criado.
- Sempre fechar o alias antes de excluir o arquivo temporário.
- Utilizar o nome retornado por CriaTrab() para excluir o arquivo, e não o alias.
- Garantir a limpeza dos arquivos temporários, inclusive em situações de erro.
- O exemplo com DBFCDX depende do suporte a esse RDD no ambiente.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Criando um arquivo de trabalho temporário
// --------------------------------------------------
User Function zCrTrab1()
    Local aArea    := GetArea()
    Local aStru    := {}
    Local aDados   := {}
    Local cAlias   := GetNextAlias()
    Local cArquivo := ""
    Local cArqFis  := ""
    Local cTexto   := ""
    Local nI       := 0

    // Define a estrutura dos campos
    aAdd(aStru, {"TMP_COD",   "C",  5, 0})
    aAdd(aStru, {"TMP_NOME",  "C", 50, 0})
    aAdd(aStru, {"TMP_NASC",  "D",  8, 0})
    aAdd(aStru, {"TMP_IDADE", "N",  3, 0})

    // Define os registros fictícios de exemplo
    aAdd(aDados, {"00001", "Dan",     SToD("20000101"), 26})
    aAdd(aDados, {"00002", "Vasques", SToD("19900101"), 36})
    aAdd(aDados, {"00003", "Joao",    SToD("19800101"), 46})

    cArquivo := CriaTrab(aStru, .T.) // Cria o arquivo temporário

    If Empty(cArquivo)
        MsgAlert("Não foi possível criar o arquivo temporário!", "Atenção")
        RestArea(aArea)

        Return
    EndIf

    DbUseArea(.T., "DBFCDX", cArquivo, cAlias, .T., .F.)

    cArqFis := cArquivo // Identifica o nome físico do arquivo criado

    If !File(cArqFis)
        cArqFis := cArquivo + GetDBExtension()
    EndIf

    // Inclui os registros no arquivo temporário
    For nI := 1 To Len(aDados)

        If RecLock(cAlias, .T.)
            (cAlias)->TMP_COD   := aDados[nI][1]
            (cAlias)->TMP_NOME  := aDados[nI][2]
            (cAlias)->TMP_NASC  := aDados[nI][3]
            (cAlias)->TMP_IDADE := aDados[nI][4]

            (cAlias)->(MsUnlock())
        Else
            ConOut("Não foi possível incluir o registro " + aDados[nI][1])
        EndIf

    Next

    (cAlias)->(DbGoTop())

    // Percorre os registros da tabela temporária
    While !(cAlias)->(EoF())

        cTexto += (cAlias)->TMP_COD + " - " + AllTrim((cAlias)->TMP_NOME) + CRLF + ;
                  "Nascimento: " + DToC((cAlias)->TMP_NASC) + CRLF + ;
                  "Idade: " + cValToChar((cAlias)->TMP_IDADE) + CRLF + CRLF

        (cAlias)->(DbSkip())

    EndDo

    MsgInfo(cTexto, "Registros da tabela temporária")

    (cAlias)->(DbCloseArea())

    // Exclui o arquivo temporário criado pela rotina
    If File(cArqFis)
        If FErase(cArqFis) <> 0
            ConOut("Não foi possível excluir o arquivo: " + cArqFis)
        EndIf
    EndIf

    RestArea(aArea)

    // Resultado esperado: Exibe os registros fictícios e exclui o arquivo temporário ao finalizar.

Return

// --------------------------------------------------
// Exemplo 2: Gerando somente um nome de arquivo
// --------------------------------------------------
User Function zCrTrab2()
    Local cArquivo := ""

    cArquivo := CriaTrab(Nil, .F.) // Gera o nome sem criar o arquivo

    MsgInfo("Nome gerado: " + cArquivo, "Atenção")

    // Resultado esperado: Nome disponível para utilização como arquivo de trabalho.

Return
