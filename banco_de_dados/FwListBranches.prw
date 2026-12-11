/*/{Protheus.doc}
Função: FWListBranches()
Objetivo: Exibir uma interface para seleção de empresas e filiais do Protheus.
Sintaxe: FWListBranches(lCheckUser, lAllEmp, lOnlySelect, aRetInfo)
Parâmetros:
- lCheckUser: Exibe apenas as filiais às quais o usuário possui acesso (padrão .T.).
- lAllEmp: Exibe todas as empresas do grupo ou apenas a empresa atual (padrão .F.).
- lOnlySelect: Retorna apenas os registros selecionados (padrão .T.).
- aRetInfo: Array contendo os campos que serão retornados (opcional).
Retorno: Array contendo as informações das filiais conforme os campos solicitados.
Campos disponíveis:
- FLAG: Indica se o registro foi selecionado.
- SM0_CODFIL: Código completo da filial.
- SM0_EMPRESA: Código da empresa.
- SM0_UNIDNEG: Código da unidade de negócio.
- SM0_FILIAL: Código da filial.
- SM0_DESCEMP: Nome da empresa.
- SM0_NOMRED: Nome reduzido da filial.
- SM0_CGC: CNPJ.
- SM0_INSC: Inscrição Estadual.
- SM0_INSCM: Inscrição Municipal.
Observações:
- Permite selecionar uma ou mais filiais.
- Os campos do retorno seguem a ordem definida em aRetInfo.
- Validar se existem registros selecionados antes de acessar o array.
- Recomenda-se manter lCheckUser como .T. para respeitar as permissões do usuário.
- Não altera automaticamente a empresa ou filial do ambiente.
- Não utilizar em JOBs ou processos sem interface gráfica.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Selecionando filiais das empresas do grupo
// --------------------------------------------------
User Function zLstBr01()
    Local aArea := GetArea()
    Local aRet  := {}
    Local cRet  := ""
    Local nI    := 0

    aRet := FWListBranches(.T., .T., .T., {"FLAG", "SM0_EMPRESA", "SM0_CODFIL", "SM0_NOMRED"})

    If ValType(aRet) == "A" .And. !Empty(aRet)

        For nI := 1 To Len(aRet)
            cRet += "Empresa: " + aRet[nI][2] + CRLF
            cRet += "Filial: " + aRet[nI][3] + CRLF
            cRet += "Nome reduzido: " + aRet[nI][4] + CRLF + CRLF
        Next

        MsgInfo(cRet, "Filiais selecionadas")
    Else
        MsgAlert("Nenhuma filial selecionada.", "Atenção")
    EndIf

    RestArea(aArea)

    // Resultado esperado: Exibe a empresa, o código e o nome das filiais selecionadas.

Return

// --------------------------------------------------
// Exemplo 2: Selecionando filiais da empresa atual
// --------------------------------------------------
User Function zLstBr02()
    Local aArea := GetArea()
    Local aRet  := {}
    Local nI    := 0

    aRet := FWListBranches(.T., .F., .T., {"SM0_CODFIL", "SM0_NOMRED"})

    If ValType(aRet) == "A" .And. !Empty(aRet)

        For nI := 1 To Len(aRet)
            ConOut("Filial: " + aRet[nI][1] + " - " + aRet[nI][2])
        Next

    Else
        MsgAlert("Nenhuma filial selecionada.", "Atenção")
    EndIf

    RestArea(aArea)

    // Resultado esperado: Exibe no console as filiais selecionadas da empresa atual.

Return
