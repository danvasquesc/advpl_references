// ==================================================
// Função: ConOut()
// Objetivo: Exibir mensagens no console do AppServer.
// Sintaxe: ConOut(cMensagem)
// Parâmetros:
//      cMensagem - Texto que será enviado ao console.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo mensagens no console
// ==================================================
User Function zConOut01()

    // Exibe uma mensagem simples no console
    ConOut("> Mensagem de teste")

    // Exibe uma mensagem com quebras de linha
    ConOut("> Primeira linha" + CRLF + "  Segunda linha" + CRLF + "  Terceira linha")
    // Resultado esperado:
    // > Mensagem de teste
    // > Primeira linha
    //   Segunda linha
    //   Terceira linha

Return

// Observações:
// - Exibe mensagens no console do AppServer.
// - As mensagens podem ser registradas no console.log, conforme a configuração do AppServer.
// - Pode ser utilizada para depuração e acompanhamento de processos.
// - Pode ser utilizada em JOBs, Web Services e rotinas automáticas.
// - Não exibe mensagens na interface gráfica do usuário.
// - Evite registrar senhas, tokens ou informações sensíveis.
// - Exemplos adaptados do Terminal de Informação.
