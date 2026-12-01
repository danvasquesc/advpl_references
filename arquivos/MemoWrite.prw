// ==================================================
// Função: MemoWrite()
// Objetivo: Gravar um conteúdo em um arquivo.
// Sintaxe: MemoWrite(cArquivo, cConteudo)
// Parâmetros:
//      cArquivo  - Caminho e nome do arquivo.
//      cConteudo - Conteúdo que será gravado.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Gerando um log simples
// ==================================================
User Function zMemo01()
    Local cArquivo  := "C:\teste\arquivo.txt"
    Local cMensagem := "Log de Teste"

    MemoWrite(cArquivo, cMensagem)

Return

// ==================================================
// Exemplo 2: Gerando um log na pasta temporária
// ==================================================
User Function zMemo02()
    Local cArquivo  := GetTempPath() + "arquivo.txt"
    Local cMensagem := "Log de Teste"

    MemoWrite(cArquivo, cMensagem)

Return

// ==================================================
// Exemplo 3: Gerando um log na Protheus Data
// ==================================================
User Function zMemo03()
    Local cArquivo  := "\x_pasta\arquivo.txt"
    Local cMensagem := "Log de Teste"

    MemoWrite(cArquivo, cMensagem)

Return

// ==================================================
// Exemplo 4: Gravando o texto de uma consulta SQL
// ==================================================
User Function zMemo04()
    Local cQuery   := ""
    Local cArquivo := "C:\teste\query_sql.txt"

    // Monta a consulta SQL
    cQuery := " SELECT " + CRLF
    cQuery += "     BM_GRUPO, " + CRLF
    cQuery += "     BM_DESC " + CRLF
    cQuery += " FROM " + CRLF
    cQuery += "     " + RetSQLName("SBM") + " SBM " + CRLF
    cQuery += " WHERE " + CRLF
    cQuery += "     SBM.D_E_L_E_T_ = ' ' " + CRLF

    // Grava o texto da consulta em um arquivo
    MemoWrite(cArquivo, cQuery)

Return

// Observações:
// - Verificar se o diretório de destino existe.
// - Verificar as permissões de gravação.
// - Cuidado ao gravar arquivos que já existem, pois o conteúdo anterior pode ser sobrescrito.
// - Pode ser utilizada para gerar logs e arquivos de texto.
// - Para gravação incremental, avaliar FWFileWriter().
// - O exemplo 4 grava a instrução SQL, não seus resultados.
// - Não é necessário executar a consulta para gravar seu texto.
