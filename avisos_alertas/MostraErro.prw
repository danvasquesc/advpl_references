// ==================================================
// Função: MostraErro()
// Objetivo: Exibir ou gravar mensagens de erro de rotinas automáticas.
// Sintaxe: MostraErro(cPath, cNome)
// Parâmetros:
//      cPath - Diretório para gravação do arquivo de log (opcional).
//      cNome - Nome do arquivo de log (opcional).
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem de erro
// ==================================================
User Function zMErro01()
    Private lMsErroAuto    := .T.
    Private lMsHelpAuto    := .T.
    Private lAutoErrNoFile := .F.

    // Registra uma mensagem de erro para demonstração
    AutoGrLog("Mensagem de erro")

    // Exibe as mensagens registradas
    MostraErro()
    // Resultado esperado: Janela contendo a mensagem de erro.

Return

// ==================================================
// Exemplo 2: Gravando uma mensagem de erro em arquivo
// ==================================================
User Function zMErro02()
    Private lMsErroAuto    := .T.
    Private lMsHelpAuto    := .T.
    Private lAutoErrNoFile := .F.

    // Registra uma mensagem de erro para demonstração
    AutoGrLog("Mensagem de erro")

    // Grava a mensagem em um arquivo de log
    MostraErro("\x_erros\", "erro_teste.log")
    // Resultado esperado: Arquivo erro_teste.log contendo a mensagem registrada.

Return

// Observações:
// - Utilizada principalmente no tratamento de erros de rotinas automáticas (MsExecAuto).
// - AutoGrLog() permite registrar mensagens personalizadas no log.
// - Sem parâmetros, MostraErro() exibe as mensagens em uma janela.
// - Informando um diretório, permite gravar as mensagens em arquivo.
// - O diretório de destino deve existir e possuir permissão de gravação.
// - Cuidado ao informar arquivos existentes, pois podem ser sobrescritos.
// - Em processos sem interface gráfica, evite utilizar a chamada sem parâmetros.
// - Para recuperar os erros em um array, avalie GetAutoGRLog() com lAutoErrNoFile := .T.
// - Em uma ExecAuto real, lMsErroAuto deve começar como .F. antes da execução.
// - Exemplos adaptados do Terminal de Informação.
