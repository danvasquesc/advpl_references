// ==================================================
// Função: MsgNoYes()
// Objetivo: Exibir uma mensagem de confirmação com as opções Não e Sim.
// Sintaxe: MsgNoYes(cMensagem, cTitulo)
// Parâmetros:
//      cMensagem - Texto da mensagem de confirmação.
//      cTitulo   - Título da janela.
// Retorno: .T. se o usuário selecionar Sim e .F. se não confirmar.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem de confirmação
// ==================================================
User Function zNoYes01()

    // Solicita a confirmação do usuário
    If MsgNoYes("Olá Mundo", "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf

    // Resultado esperado:
    // Não = .F.
    // Sim = .T.

Return

// ==================================================
// Exemplo 2: Concatenando uma mensagem com o horário
// ==================================================
User Function zNoYes02()

    // Solicita a confirmação exibindo o horário atual
    If MsgNoYes("Olá Mundo, agora é " + Time(), "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf
    // Resultado esperado: Mensagem correspondente à confirmação do usuário.

Return

// ==================================================
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// ==================================================
User Function zNoYes03()

    // Solicita a confirmação utilizando duas linhas
    If MsgNoYes("Olá Mundo," + Chr(13) + Chr(10) + "agora é " + Time(), "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf
    // Resultado esperado: Janela de confirmação com mensagem em duas linhas.

Return

// ==================================================
// Exemplo 4: Exibindo uma mensagem com tags HTML
// ==================================================
User Function zNoYes04()

    // Solicita a confirmação utilizando formatação HTML
    If MsgNoYes('<h1>Confirma?</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>', "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf
    // Resultado esperado: Janela de confirmação com mensagem formatada.

Return

// Observações:
// - Exibe uma janela com as opções Não e Sim.
// - Possui o mesmo comportamento lógico de retorno da função MsgYesNo().
// - A diferença está na apresentação das opções de confirmação.
// - Retorna .T. quando o usuário seleciona Sim, e não quando seleciona Não.
// - Indicada para confirmações que exigem maior cautela do usuário.
// - A função não executa nem cancela operações automaticamente.
// - A renderização de HTML depende da versão e do cliente utilizado.
// - Não utilizar em JOBs ou processos sem interface gráfica.
// - Exemplos adaptados do Terminal de Informação.
