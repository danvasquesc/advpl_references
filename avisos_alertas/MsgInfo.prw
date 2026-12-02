// ==================================================
// Função: MsgInfo()
// Objetivo: Exibir uma mensagem informativa ao usuário.
// Sintaxe: MsgInfo(cMensagem, cTitulo)
// Parâmetros:
//      cMensagem - Texto da mensagem informativa.
//      cTitulo   - Título da janela.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem simples
// ==================================================
User Function zMInfo01()

    // Exibe uma mensagem informativa
    MsgInfo("Olá Mundo", "Atenção")
    // Resultado esperado: Janela informativa com a mensagem Olá Mundo.

Return

// ==================================================
// Exemplo 2: Concatenando uma mensagem com o horário
// ==================================================
User Function zMInfo02()

    // Exibe uma mensagem com o horário atual
    MsgInfo("Olá Mundo, agora é " + Time(), "Atenção")
    // Resultado esperado: Olá Mundo, agora é 14:30:00

Return

// ==================================================
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// ==================================================
User Function zMInfo03()

    // Exibe uma mensagem em duas linhas
    MsgInfo("Olá Mundo," + Chr(13) + Chr(10) + "agora é " + Time(), "Atenção")
    // Resultado esperado:
    // Olá Mundo,
    // agora é 14:30:00

Return

// ==================================================
// Exemplo 4: Exibindo uma mensagem com tags HTML
// ==================================================
User Function zMInfo04()

    // Exibe uma mensagem com formatação HTML
    MsgInfo('<h1>Atenção:</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>', "Atenção")

    // Resultado esperado: Mensagem formatada com título, negrito e horário em vermelho.

Return

// Observações:
// - Exibe uma mensagem com símbolo de informação.
// - Indicada para comunicar resultados, informações e operações concluídas.
// - Permite definir o título da janela.
// - Chr(13) + Chr(10) pode ser substituído por CRLF.
// - A renderização de HTML depende da versão e do cliente utilizado.
// - Não utilizar em JOBs ou processos sem interface gráfica.
// - Exemplos adaptados do Terminal de Informação.
