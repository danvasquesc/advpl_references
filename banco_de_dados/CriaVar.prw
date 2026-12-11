/*/{Protheus.doc}
Função: CriaVar()
Objetivo: Obter um valor inicial compatível com a definição de um campo no dicionário de dados.
Sintaxe: CriaVar(cCampo, lIniPad)
Parâmetros:
- cCampo: Nome do campo cadastrado na SX3.
- lIniPad: Indica se deve considerar o inicializador padrão do campo.
Retorno: Conteúdo compatível com o tipo de dado definido no dicionário.
Observações:
- Consulta as definições do campo no dicionário de dados.
- Considera o tipo e o tamanho definidos na SX3.
- Com lIniPad igual a .T., avalia o inicializador padrão do campo.
- Com lIniPad igual a .F., retorna o conteúdo inicial sem avaliar o inicializador padrão.
- Pode retornar valores dos tipos caractere, numérico, data ou lógico.
- Não cria automaticamente uma variável com o nome do campo.
- O retorno deve ser atribuído a uma variável previamente declarada.
- É útil na preparação de variáveis utilizadas em cadastros e rotinas automáticas.
- Inicializadores padrão podem executar funções e produzir efeitos colaterais.
- Avaliar o inicializador antes de utilizar .T. em campos com numeração automática.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Inicializando uma variável caractere
// --------------------------------------------------
User Function zCrVar01()
    Local cCodPed := ""

    cCodPed := CriaVar("C5_NUM", .F.) // Inicializa conforme o dicionário

    MsgInfo("Conteúdo: [" + cCodPed + "]" + CRLF + ;
            "Tamanho: " + cValToChar(Len(cCodPed)) + CRLF + ;
            "Tipo: " + ValType(cCodPed), "Atenção")

    // Resultado esperado: Variável caractere inicializada conforme a definição do campo C5_NUM.

Return

// --------------------------------------------------
// Exemplo 2: Inicializando uma variável numérica
// --------------------------------------------------
User Function zCrVar02()
    Local nQuant := 0

    nQuant := CriaVar("C6_QTDVEN", .F.)

    MsgInfo("Quantidade: " + cValToChar(nQuant) + CRLF + ;
            "Tipo: " + ValType(nQuant), "Atenção")

    // Resultado esperado: Quantidade igual a 0 e tipo N.

Return

// --------------------------------------------------
// Exemplo 3: Considerando o inicializador padrão
// --------------------------------------------------
User Function zCrVar03()
    Local xValor := Nil

    // Considera que o campo ZZZ_CAMP01 possui o inicializador padrão "PENDENTE"
    If Select("ZZZ") > 0

        If ZZZ->(FieldPos("ZZZ_CAMP01")) > 0

            xValor := CriaVar("ZZZ_CAMP01", .T.)

            MsgInfo("Conteúdo inicial: " + cValToChar(xValor), "Atenção")

        Else
            MsgAlert("Campo customizado não encontrado!", "Atenção")
        EndIf

    Else
        MsgAlert("A tabela ZZZ não está aberta!", "Atenção")
    EndIf

    // Resultado esperado: PENDENTE, caso o inicializador padrão esteja configurado conforme o exemplo.

Return
