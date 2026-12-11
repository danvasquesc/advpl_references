/*/{Protheus.doc}
Função: MsgAlert()
Objetivo: Exibir uma mensagem de alerta ao usuário.
Sintaxe: MsgAlert(cMensagem, cTitulo)
Parâmetros:
- cMensagem: Texto da mensagem de alerta.
- cTitulo: Título da janela.
Observações:
- Exibe uma mensagem com símbolo de alerta (triângulo amarelo).
- Indicada para avisos e situações que exigem atenção do usuário.
- Permite definir o título da janela.
- Chr(13) + Chr(10) pode ser substituído por CRLF.
- A renderização de HTML depende da versão e do cliente utilizado.
- Não utilizar em JOBs ou processos sem interface gráfica.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Exibindo uma mensagem simples
// --------------------------------------------------
User Function zMAlrt01()

    MsgAlert("Olá Mundo", "Atenção") // Exibe uma mensagem de alerta

    // Resultado esperado: Janela de alerta com a mensagem Olá Mundo.

Return

// --------------------------------------------------
// Exemplo 2: Concatenando uma mensagem com o horário
// --------------------------------------------------
User Function zMAlrt02()

    MsgAlert("Olá Mundo, agora é " + Time(), "Atenção") // Exibe uma mensagem com o horário atual

    // Resultado esperado: Olá Mundo, agora é 14:30:00

Return

// --------------------------------------------------
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// --------------------------------------------------
User Function zMAlrt03()

    MsgAlert("Olá Mundo," + Chr(13) + Chr(10) + "agora é " + Time(), "Atenção") // Exibe uma mensagem em duas linhas

    // Resultado esperado: Olá Mundo,
    //                     agora é 14:30:00

Return

// --------------------------------------------------
// Exemplo 4: Exibindo uma mensagem com tags HTML
// --------------------------------------------------
User Function zMAlrt04()

    MsgAlert('<h1>Atenção:</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>', "Atenção") // Exibe uma mensagem com formatação HTML

    // Resultado esperado: Mensagem formatada com título, negrito e horário em vermelho.

Return
