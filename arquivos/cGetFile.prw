// ==================================================
// Função: cGetFile()
// Objetivo: Abrir uma janela para seleção de arquivos.
// Sintaxe: cGetFile(cMascara, cTitulo, nMascPadrao, cDirInicial, lSalvar, nOpcoes, lArvore)
// Parâmetros:
//      cMascara    - Filtro dos tipos de arquivos.
//      cTitulo     - Título da janela de seleção.
//      nMascPadrao - Índice da máscara padrão.
//      cDirInicial - Diretório inicial.
//      lSalvar     - .T. para salvar ou .F. para abrir.
//      nOpcoes     - Opções de navegação e seleção.
//      lArvore     - Opção de exibição do diretório do servidor.
// Retorno: Caminho do arquivo selecionado.
// Constantes utilizadas:
//      GETF_LOCALHARD    - Exibe os discos locais.
//      GETF_NETWORKDRIVE - Exibe as unidades de rede.
//      GETF_NOCHANGEDIR  - Impede a alteração do diretório.
// ==================================================

#Include "Protheus.ch"

// ==================================================
// Exemplo 1: Selecionando arquivos TXT ou XML
// ==================================================
User Function zGetFile1()
    Local cArqAux := ""

    cArqAux := cGetFile("Arquivo TXT|*.txt|Arquivo XML|*.xml", "Seleção de Arquivos", 0, "C:\TOTVS\", .F., GETF_LOCALHARD + GETF_NETWORKDRIVE, .T.)

    If !Empty(cArqAux)
        MsgInfo("Arquivo escolhido: " + cArqAux, "Atenção")
    EndIf

Return

// ==================================================
// Exemplo 2: Seleção sem alteração de diretório
// ==================================================
User Function zGetFile2()
    Local cArqAux := ""

    cArqAux := cGetFile("Selecione um Arquivo (*.*)|*.*", "Seleção de Arquivos", 0, "C:\TOTVS\", .F., GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_NOCHANGEDIR, .F.)

    If !Empty(cArqAux)
        MsgInfo("Arquivo escolhido: " + cArqAux, "Atenção")
    EndIf

Return

// Observações:
// - Permite definir filtros por extensão de arquivo.
// - Verificar se o usuário selecionou algum arquivo.
// - GETF_NOCHANGEDIR restringe a navegação entre pastas.
// - Validar o comportamento no SmartClient ou WebApp.
