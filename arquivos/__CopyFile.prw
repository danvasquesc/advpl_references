// ==================================================
// Função: __CopyFile()
// Objetivo: Copiar arquivos entre dois diretórios.
// Sintaxe: __CopyFile(cOrigem, cDestino)
// Parâmetros:
//  cOrigem  - Caminho do arquivo de origem.
//  cDestino - Caminho do arquivo de destino.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Copiando um arquivo para a Protheus Data
// ==================================================
User Function zCpy01()
    Local aArea := GetArea()

    __CopyFile("E:\teste.txt", "\teste_copiado.txt")

    RestArea(aArea)
Return

// ==================================================
// Exemplo 2: Copiando um arquivo entre diretórios
// ==================================================
User Function zCpy02()
    Local aArea := GetArea()

    __CopyFile("E:\teste.txt", "E:\teste_novo.txt")

    RestArea(aArea)
Return

// Observações:
// - Verificar se o arquivo de origem existe.
// - Verificar se o diretório de destino existe.
// - Verificar as permissões de leitura e gravação.
// - A utilização de caminhos locais depende do ambiente.
// - Versões recentes do Protheus podem apresentar warning durante a compilação ao utilizar esta função.
// - Avaliar a utilização de SmCopy() como alternativa
