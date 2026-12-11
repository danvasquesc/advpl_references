/*/{Protheus.doc}
Comando: Copy To
Objetivo: Exportar registros da área de trabalho atual para um arquivo.
Sintaxe: Copy To (cArquivo) [FIELDS Campos] [FOR Condicao] [DELIMITED]
Parâmetros:
- cArquivo: Caminho e nome do arquivo de destino.
- FIELDS: Define os campos que serão exportados (opcional).
- FOR: Define uma condição para selecionar os registros (opcional).
- DELIMITED: Exporta os registros em formato texto delimitado.
Observações:
- Realiza a exportação dos registros da área de trabalho selecionada.
- Permite selecionar campos específicos através de FIELDS.
- Permite restringir os registros através de FOR, WHILE e NEXT.
- O formato do arquivo depende das opções utilizadas e do RDD.
- A extensão .xls não transforma automaticamente o arquivo em uma planilha Excel.
- Arquivos delimitados podem ser importados pelo Excel e por outras ferramentas.
- Copy File é um comando distinto, utilizado para copiar arquivos existentes.
- O caminho informado deve existir e possuir permissões de gravação.
- Verificar se o destino já existe antes de realizar a exportação.
- Evitar exportar informações confidenciais ou registros desnecessários.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Exportando registros de uma tabela
// --------------------------------------------------
User Function zCopyT01()
    Local aArea    := GetArea()
    Local aAreaSB1 := SB1->(GetArea())
    Local cArquivo := "\system\produtos_" + GetNextAlias() + ".txt"
    Local cFilial  := FWxFilial("SB1")

    DbSelectArea("SB1")
    SB1->(DbSetOrder(1)) // Filial + Código
    SB1->(DbGoTop())

    If !File(cArquivo)

        // Exporta até dez registros percorridos, considerando a filial
        Copy To (cArquivo) FIELDS B1_COD, B1_DESC FOR B1_FILIAL == cFilial .And. !Deleted() NEXT 10 DELIMITED

        If File(cArquivo)
            MsgInfo("Arquivo gerado: " + cArquivo, "Atenção")
        Else
            MsgAlert("Não foi possível gerar o arquivo!", "Atenção")
        EndIf

    Else
        MsgAlert("O arquivo de destino já existe!", "Atenção")
    EndIf

    RestArea(aAreaSB1)
    RestArea(aArea)

    // Resultado esperado: Arquivo texto contendo os campos B1_COD e B1_DESC dos registros selecionados.

Return

// --------------------------------------------------
// Exemplo 2: Copiando um arquivo com Copy File
// --------------------------------------------------
User Function zCopyT02()
    Local cOrigem  := "\system\origem_" + GetNextAlias() + ".txt"
    Local cDestino := "\system\destino_" + GetNextAlias() + ".txt"

    If !File(cOrigem) .And. !File(cDestino)

        If MemoWrite(cOrigem, "Teste de cópia de arquivos" + CRLF)

            Copy File (cOrigem) To (cDestino)

            If File(cDestino)
                MsgInfo("Arquivo copiado com sucesso!", "Atenção")
            Else
                MsgAlert("Não foi possível copiar o arquivo!", "Atenção")
            EndIf

        Else
            MsgAlert("Não foi possível criar o arquivo de origem!", "Atenção")
        EndIf

    Else
        MsgAlert("Um dos arquivos já existe!", "Atenção")
    EndIf

    // Resultado esperado: Arquivo de destino contendo uma cópia do arquivo de origem.

Return

// --------------------------------------------------
// Exemplo legado: Enviando um arquivo para a porta LPT1
// --------------------------------------------------
// Copy File "C:\teste\arquivo.txt" To LPT1
// A utilização depende do suporte à porta de impressão e do ambiente.
