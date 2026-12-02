// ==================================================
// Função: Alert()
// Objetivo: Exibir uma mensagem de alerta na tela.
// Sintaxe: Alert(xExpressao)
// Parâmetros:
//      xExpressao - Conteúdo da mensagem que será exibida.
// Retorno: Não utilizado nos exemplos.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem simples
// ==================================================
User Function zAlert01()

    // Exibe uma mensagem de alerta
    Alert("Olá Mundo")
    // Resultado esperado: Olá Mundo

Return

// ==================================================
// Exemplo 2: Concatenando uma mensagem com o horário
// ==================================================
User Function zAlert02()

    // Exibe uma mensagem com o horário atual
    Alert("Olá Mundo, agora é " + Time())
    // Resultado esperado: Olá Mundo, agora é 14:30:00

Return

// ==================================================
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// ==================================================
User Function zAlert03()

    // Exibe uma mensagem em duas linhas
    Alert("Olá Mundo," + Chr(13) + Chr(10) + "agora é " + Time())

    // Resultado esperado:
    // Olá Mundo,
    // agora é 14:30:00

Return

// ==================================================
// Exemplo 4: Exibindo uma mensagem com tags HTML
// ==================================================
User Function zAlert04()

    // Exibe uma mensagem com formatação HTML
    Alert('<h1>Atenção:</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>')

    // Resultado esperado: Mensagem formatada com título, negrito e horário em vermelho.

Return

// Observações:
// - Exibe uma mensagem de alerta ao usuário.
// - Permite concatenar textos e resultados de funções.
// - Chr(13) + Chr(10) pode ser substituído por CRLF.
// - A renderização de HTML pode variar conforme o cliente e a versão do Protheus.
// - Não utilizar em JOBs ou processos sem interface gráfica.
// - Exemplos adaptados do Terminal de Informação.
