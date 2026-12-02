// ==================================================
// Função: Aviso()
// Objetivo: Exibir uma mensagem personalizada com botões e opções de configuração.
// Sintaxe: Aviso(cTitulo, cMensagem, aBotoes, nSize, cText, nRotAutDefault, cBitmap, lEdit, nTimer, nOpcPadrao)
// Parâmetros:
//      cTitulo        - Título da janela.
//      cMensagem      - Texto da mensagem.
//      aBotoes        - Array contendo os botões disponíveis.
//      nSize          - Tamanho da janela (1, 2 ou 3).
//      cText          - Subtítulo da mensagem.
//      nRotAutDefault - Opção padrão em rotina automática.
//      cBitmap        - Nome da imagem utilizada em versões antigas.
//      lEdit          - Permite editar o conteúdo da mensagem.
//      nTimer         - Tempo de exibição em milissegundos.
//      nOpcPadrao     - Índice da opção padrão.
// Retorno: Número correspondente à opção selecionada.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Exibindo uma mensagem pequena
// ==================================================
User Function zAviso01()
    Local cMsg := "Mensagem de teste"

    // Exibe uma mensagem pequena com um botão
    Aviso("Título", cMsg, {"OK"}, 1, "Subtítulo")
    // Resultado esperado: Janela pequena com o botão OK.

Return

// ==================================================
// Exemplo 2: Exibindo uma mensagem com vários botões
// ==================================================
User Function zAviso02()
    Local cMsg := "Deseja continuar?"
    Local nOpc := 0

    // Exibe uma mensagem com três opções
    nOpc := Aviso("Confirmação", cMsg, {"Sim", "Não", "Talvez"}, 2, "Selecione uma opção")

    // Verifica a opção selecionada
    Do Case
        Case nOpc == 1
            MsgInfo("Clicou no Sim", "Atenção")

        Case nOpc == 2
            MsgInfo("Clicou no Não", "Atenção")

        Case nOpc == 3
            MsgInfo("Clicou no Talvez", "Atenção")
    EndCase
    // Resultado esperado:
    // 1 = Sim
    // 2 = Não
    // 3 = Talvez

Return

// ==================================================
// Exemplo 3: Exibindo uma mensagem grande com ícone
// ==================================================
User Function zAviso03()
    Local cMsg := "Mensagem de teste"

    // Exibe uma mensagem grande com um bitmap personalizado. O parâmetro de bitmap pertence às versões antigas.
    Aviso("Título", cMsg, {"OK"}, 3, "Subtítulo", , "BR_AZUL")

    // Resultado esperado: Janela grande com botão OK.
    // A exibição do bitmap depende da versão utilizada.

Return

// ==================================================
// Exemplo 4: Fechando uma mensagem automaticamente
// ==================================================
User Function zAviso04()
    Local cMsg := "Esta mensagem será fechada em 5 segundos."

    // Exibe uma mensagem com fechamento automático
    Aviso("Título", cMsg, {"OK"}, 2, "Subtítulo", , , , 5000)
    // Resultado esperado: A janela será fechada após 5 segundos.

Return

// Observações:
// - Permite personalizar o título, o texto e os botões da janela.
// - O retorno corresponde à posição do botão no array.
// - nSize: 1 = Pequena, 2 = Média, 3 = Grande.
// - nTimer recebe o tempo em milissegundos.
// - 1000 milissegundos correspondem a 1 segundo.
// - O parâmetro cBitmap foi descontinuado a partir do Protheus 12.
// - Para rotinas automáticas, avaliar o parâmetro nRotAutDefault.
// - Exemplos adaptados do Terminal de Informação.
