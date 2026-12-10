/*/{Protheus.doc}
Classe: FWFileReader()
Objetivo: Realizar a leitura de arquivos.
Sintaxe: oFile := FWFileReader():New(cArquivo)
Parâmetros:
- cArquivo: Caminho do arquivo que será lido.
Principais métodos:
- New(): Instancia a classe.
- Open(): Abre o arquivo para leitura.
- EoF(): Verifica se chegou ao final do arquivo.
- HasLine(): Verifica se existem linhas para leitura.
- GetLine(): Retorna a próxima linha do arquivo.
- FullRead(): Realiza a leitura de todo o conteúdo.
- Close(): Fecha o arquivo.
Observações:
- Validar se o arquivo foi aberto com sucesso.
- Fechar o arquivo após finalizar a leitura.
- Utilizar HasLine() e GetLine() para leitura por linha.
- Utilizar FullRead() para obter todo o conteúdo.
- Em arquivos grandes, considerar o consumo de memória antes de utilizar FullRead().
Referências: https://tdn.totvs.com/display/framework/FWFileReader
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Leitura de um arquivo linha a linha
// --------------------------------------------------
User Function zReadFile1()
    Local oFile   := Nil
    Local cLinAtu := ""

    oFile := FWFileReader():New("C:\TOTVS\Arquivo.txt") // Define o arquivo que será lido

    If oFile:Open()

        // Percorre todas as linhas do arquivo
        While oFile:HasLine()

            cLinAtu := oFile:GetLine() // Obtém o conteúdo da linha atual

            ConOut("Linha: " + cLinAtu) // Exibe a linha no console do AppServer

        EndDo

        oFile:Close() // Fecha o arquivo

    Else
        MsgStop("Não foi possível abrir o arquivo.", "Atenção")
    EndIf

Return

// --------------------------------------------------
// Exemplo 2: Leitura de todo o conteúdo do arquivo
// --------------------------------------------------
User Function zReadFile2()
    Local oFile     := Nil
    Local cConteudo := ""

    oFile := FWFileReader():New("C:\TOTVS\Arquivo.txt") // Define o arquivo que será lido

    If oFile:Open()

        If !oFile:EoF()
            cConteudo := oFile:FullRead() // Realiza a leitura completa do arquivo
            Alert(cConteudo) // Exibe o conteúdo
        EndIf

        oFile:Close() // Fecha o arquivo

    Else
        MsgStop("Não foi possível abrir o arquivo.", "Atenção")
    EndIf

Return
