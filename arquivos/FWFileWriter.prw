/*/{Protheus.doc}
Classe: FWFileWriter()
Objetivo: Criar arquivos e gravar conteúdos de forma incremental.
Exemplo de inicialização: oFWriter := FWFileWriter():New(cArquivo, .T.)
Principais métodos:
- New(): Instancia a classe.
- Create(): Cria o arquivo.
- Write(): Grava conteúdo no arquivo.
- Close(): Fecha o arquivo.
- Error(): Obtém informações sobre erros.
- Constantes utilizadas: CRLF - Quebra de linha.
Observações:
- Verificar se o arquivo foi criado com sucesso.
- Utilizar Write() para gravar conteúdos incrementalmente.
- Utilizar CRLF para inserir quebras de linha.
- Fechar o arquivo após finalizar a gravação.
- Validar o comportamento quando o arquivo já existir.
- Pode ser utilizado para geração de logs, arquivos TXT, arquivos CSV e exportação de resultados de consultas.
- Em produção, tratar também eventuais falhas de gravação.
// Referências: https://tdn.totvs.com/display/framework/FWFileWriter
/*/

#Include "Protheus.ch"
#Include "TopConn.ch"

// --------------------------------------------------
// Exemplo 1: Gravando um texto simples
// --------------------------------------------------
User Function zWriteTxt1()
    Local cPasta   := GetTempPath()
    Local cArquivo := "teste1.txt"
    Local oFWriter := Nil

    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.) // Instancia a classe de gravação

    If !oFWriter:Create()
        MsgStop("Erro ao gerar o arquivo: " + CRLF + oFWriter:Error():Message, "Atenção") // Exibe a mensagem de erro
    Else
        oFWriter:Write("Hello World" + CRLF) // Grava o conteúdo no arquivo

        oFWriter:Close() // Fecha o arquivo

        // Pergunta se o usuário deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso!" + CRLF + cPasta + cArquivo + CRLF + "Deseja abrir?", "Atenção")
            ShellExecute("OPEN", cArquivo, "", cPasta, 1)
        EndIf
    EndIf

Return

// --------------------------------------------------
// Exemplo 2: Gravando os resultados de uma consulta SQL
// --------------------------------------------------
User Function zWriteTxt2()
    Local cPasta   := GetTempPath()
    Local cArquivo := "teste2.txt"
    Local cQuery   := ""
    Local cLinha   := ""
    Local oFWriter := Nil

    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.) // Instancia a classe de gravação

    If !oFWriter:Create()
        MsgStop("Erro ao gerar o arquivo: " + CRLF + oFWriter:Error():Message, "Atenção")
    Else

        // Monta a consulta SQL
        cQuery := " SELECT BM_GRUPO, BM_DESC " + CRLF
        cQuery += " FROM " + RetSQLName("SBM") + " SBM " + CRLF
        cQuery += " WHERE BM_FILIAL = '" + FWxFilial("SBM") + "' " "AND SBM.D_E_L_E_T_ = ' ' " + CRLF

        TCQuery cQuery New Alias "QRY_SBM" // Executa a consulta

        // Percorre os registros retornados
        While !QRY_SBM->(EoF())

            // Monta o conteúdo da linha
            cLinha := ""
            cLinha += QRY_SBM->BM_GRUPO + ";"
            cLinha += QRY_SBM->BM_DESC  + ";"

            oFWriter:Write(cLinha + CRLF) // Grava a linha no arquivo

            QRY_SBM->(DbSkip()) // Avança para o próximo registro
        EndDo

        QRY_SBM->(DbCloseArea()) // Fecha o alias da consulta

        oFWriter:Close() // Fecha o arquivo

        // Pergunta se o usuário deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso!" + CRLF + cPasta + cArquivo + CRLF + "Deseja abrir?", "Atenção")
            ShellExecute("OPEN", cArquivo, "", cPasta, 1)
        EndIf
        
    EndIf

Return
