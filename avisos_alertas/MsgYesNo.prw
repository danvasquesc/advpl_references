/*/{Protheus.doc}
Função: MsgYesNo()
Objetivo: Exibir uma mensagem de confirmação com as opções Sim e Não.
Sintaxe: MsgYesNo(cMensagem, cTitulo)
Parâmetros:
- cMensagem: Texto da mensagem de confirmação.
- cTitulo: Título da janela.
Retorno:
- .T. quando o usuário seleciona Sim.
- .F. quando o usuário não confirma.
Observações:
- Exibe uma janela com as opções Sim e Não.
- Retorna um valor lógico conforme a confirmação do usuário.
- Pode ser utilizada diretamente em uma estrutura If.
- Indicada para confirmar operações antes de sua execução.
- A função não executa nem cancela operações automaticamente.
- A renderização de HTML depende da versão e do cliente utilizado.
- Não utilizar em JOBs ou processos sem interface gráfica.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Exibindo uma mensagem de confirmação
// --------------------------------------------------
User Function zYesNo01()

    If MsgYesNo("Olá Mundo", "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf

    // Resultado esperado: Sim = .T.; Não = .F.

Return

// --------------------------------------------------
// Exemplo 2: Concatenando uma mensagem com o horário
// --------------------------------------------------
User Function zYesNo02()

    If MsgYesNo("Olá Mundo, agora é " + Time(), "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf

    // Resultado esperado: Janela de confirmação exibindo o horário atual.

Return

// --------------------------------------------------
// Exemplo 3: Exibindo uma mensagem com quebra de linha
// --------------------------------------------------
User Function zYesNo03()

    If MsgYesNo("Olá Mundo," + CRLF + "agora é " + Time(), "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf

    // Resultado esperado: Janela de confirmação com mensagem em duas linhas.

Return

// --------------------------------------------------
// Exemplo 4: Exibindo uma mensagem com tags HTML
// --------------------------------------------------
User Function zYesNo04()

    If MsgYesNo('<h1>Confirma?</h1><br>Olá <b>Mundo</b>, agora é <font color="#FF0000">' + Time() + '</font>', "Confirma?")
        Alert("Clicou no Sim")
    Else
        Alert("Não confirmou")
    EndIf

    // Resultado esperado: Janela de confirmação com título, negrito e horário em vermelho.

Return
