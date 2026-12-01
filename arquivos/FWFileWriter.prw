// ==================================================
// Classe: FWFileWriter()
// Objetivo: Criar arquivos e gravar conteúdos de forma incremental.
// Exemplo de inicialização: oFWriter := FWFileWriter():New(cArquivo, .T.)
// Principais métodos:
//      New()    - Instancia a classe.
//      Create() - Cria o arquivo.
//      Write()  - Grava conteúdo no arquivo.
//      Close()  - Fecha o arquivo.
//      Error()  - Obtém informações sobre erros.
// Constantes utilizadas: CRLF - Quebra de linha.
// ==================================================

#Include "Protheus.ch"
#Include "TopConn.ch"

// ==================================================
// Exemplo 1: Gravando um texto simples
// ==================================================
User Function zWriteTxt1()
    Local cPasta   := GetTempPath()
    Local cArquivo := "teste1.txt"
    Local oFWriter := Nil

    // Instancia a classe de gravação
    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.)

    If !oFWriter:Create()

        // Exibe a mensagem de erro
        MsgStop("Erro ao gerar o arquivo: " + CRLF + ;
                oFWriter:Error():Message, "Atenção")

    Else

        // Grava o conteúdo no arquivo
        oFWriter:Write("Hello World" + CRLF)

        // Fecha o arquivo
        oFWriter:Close()

        // Pergunta se o usuário deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso!" + CRLF + ;
                    cPasta + cArquivo + CRLF + ;
                    "Deseja abrir?", "Atenção")

            ShellExecute("OPEN", cArquivo, "", cPasta, 1)

        EndIf

    EndIf

Return

// ==================================================
// Exemplo 2: Gravando os resultados de uma consulta SQL
// ==================================================
User Function zWriteTxt2()
    Local cPasta   := GetTempPath()
    Local cArquivo := "teste2.txt"
    Local cQuery   := ""
    Local cLinha   := ""
    Local oFWriter := Nil

    // Instancia a classe de gravação
    oFWriter := FWFileWriter():New(cPasta + cArquivo, .T.)

    If !oFWriter:Create()

        MsgStop("Erro ao gerar o arquivo: " + CRLF + ;
                oFWriter:Error():Message, "Atenção")

    Else

        // Monta a consulta SQL
        cQuery := " SELECT " + CRLF
        cQuery += "     BM_GRUPO, BM_DESC " + CRLF
        cQuery += " FROM " + CRLF
        cQuery += "     " + RetSQLName("SBM") + " SBM " + CRLF
        cQuery += " WHERE " + CRLF
        cQuery += "     BM_FILIAL = '" + FWxFilial("SBM") + "' " + CRLF
        cQuery += "     AND SBM.D_E_L_E_T_ = ' ' " + CRLF

        // Executa a consulta
        TCQuery cQuery New Alias "QRY_SBM"

        // Percorre os registros retornados
        While !QRY_SBM->(EoF())

            // Monta o conteúdo da linha
            cLinha := ""
            cLinha += QRY_SBM->BM_GRUPO + ";"
            cLinha += QRY_SBM->BM_DESC  + ";"

            // Grava a linha no arquivo
            oFWriter:Write(cLinha + CRLF)

            // Avança para o próximo registro
            QRY_SBM->(DbSkip())

        EndDo

        // Fecha o alias da consulta
        QRY_SBM->(DbCloseArea())

        // Fecha o arquivo
        oFWriter:Close()

        // Pergunta se o usuário deseja abrir o arquivo
        If MsgYesNo("Arquivo gerado com sucesso!" + CRLF + ;
                    cPasta + cArquivo + CRLF + ;
                    "Deseja abrir?", "Atenção")

            ShellExecute("OPEN", cArquivo, "", cPasta, 1)

        EndIf

    EndIf

Return

// Observações:
// - Verificar se o arquivo foi criado com sucesso.
// - Utilizar Write() para gravar conteúdos incrementalmente.
// - Utilizar CRLF para inserir quebras de linha.
// - Fechar o arquivo após finalizar a gravação.
// - Validar o comportamento quando o arquivo já existir.
// - Pode ser utilizado para geração de logs, arquivos TXT, arquivos CSV e exportação de resultados de consultas.
// - Em produção, tratar também eventuais falhas de gravação.

// Referências:
// https://tdn.totvs.com/display/framework/FWFileWriter
