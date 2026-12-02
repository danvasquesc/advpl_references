// ==================================================
// Função: MsgStop()
// Objetivo: Exibir uma mensagem de erro ao usuário.
// Sintaxe: MsgStop(cMensagem, cTitulo)
// Parâmetros:
//      cMensagem - Texto da mensagem de erro.
//      cTitulo   - Título da janela.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem simples
// ==================================================
User Function zMStop01()

    // Exibe uma mensagem de erro
    MsgStop("Olá Mundo", "Atenção")
    // Resultado esperado: Janela de erro com a mensagem Olá Mundo.

Return

// ==================================================
// Exemplo 2: Concatenando uma mensagem com o horário
// ==================================================
User Function zMStop02()

    // Exibe uma mensagem com o horário atual
    MsgStop("Olá Mundo, agora é " + Time(), "Atenção")
    // Resultado esperado: Olá Mundo, agora é 14:30:00

Return

// ==================================================
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// ==================================================
User Function zMStop03()

    // Exibe uma mensagem em duas linhas
    MsgStop("Olá Mundo," + Chr(13) + Chr(10) + "agora é " + Time(), "Atenção")
    // Resultado esperado:
    // Olá Mundo,
    // agora é 14:30:00

Return

// ==================================================
// Exemplo 4: Exibindo uma mensagem com tags HTML
// ==================================================
User Function zMStop04()

    // Exibe uma mensagem com formatação HTML
    MsgStop('<h1>Atenção:</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>', "Atenção")
    // Resultado esperado: Mensagem formatada com título, negrito e horário em vermelho.

Return

// Observações:
// - Exibe uma mensagem com símbolo de erro.
// - Indicada para comunicar falhas, erros de validação e operações inválidas.
// - Permite definir o título da janela.
// - Não interrompe automaticamente a execução do código.
// - Utilize Return ou outra estrutura de controle para impedir a continuidade da rotina.
// - A renderização de HTML depende da versão e do cliente utilizado.
// - Não utilizar em JOBs ou processos sem interface gráfica.
// - Exemplos adaptados do Terminal de Informação.
