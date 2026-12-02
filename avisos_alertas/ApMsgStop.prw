// ==================================================
// Função: ApMsgStop()
// Objetivo: Exibir uma mensagem de erro ao usuário.
// Sintaxe: ApMsgStop(cMensagem, cTitulo)
// Parâmetros:
//      cMensagem - Texto da mensagem de erro.
//      cTitulo   - Título da janela.
// Retorno: Nil.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem de erro
// ==================================================
User Function zApStp01()

    // Exibe uma mensagem de erro
    ApMsgStop("Mensagem de teste", "Atenção")
    // Resultado esperado: Janela de erro com a mensagem informada.

Return

// ==================================================
// Exemplo 2: Exibindo uma mensagem com texto em negrito
// ==================================================
User Function zApStp02()

    // Exibe uma mensagem com formatação HTML
    ApMsgStop("Mensagem de <b>teste</b>", "Atenção")
    // Resultado esperado: Mensagem com a palavra teste em negrito, quando suportado.

Return

// Observações:
// - Indicada para apresentar erros e situações impeditivas.
// - Permite definir o título da janela.
// - Pode utilizar tags HTML para formatar a mensagem, conforme a versão do cliente.
// - A função não interrompe automaticamente a execução do código.
// - Utilize Return ou outra estrutura de controle quando necessário.
// - Não utilizar em processos sem interface gráfica.
// - Exemplos adaptados do Terminal de Informação.
