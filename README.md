<h1 align="center">ADVPL References</h1>

<p align="center">
  <strong>Base de conhecimento e referências técnicas para desenvolvimento em ADVPL.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Linguagem-ADVPL-blue?style=flat-square" alt="ADVPL" />
  <img src="https://img.shields.io/badge/ERP-TOTVS%20Protheus-0078D4?style=flat-square" alt="TOTVS Protheus" />
  <img src="https://img.shields.io/badge/Documentação-ProtheusDOC-orange?style=flat-square" alt="ProtheusDOC" />
  <img src="https://img.shields.io/badge/Editor-VS%20Code-007ACC?style=flat-square" alt="Visual Studio Code" />
  <img src="https://img.shields.io/badge/Status-Em%20Desenvolvimento-success?style=flat-square" alt="Status" />
</p>

<p align="center">
  <a href="https://github.com/danvasquesc/advpl_references/stargazers">
    <img src="https://img.shields.io/github/stars/danvasquesc/advpl_references?style=flat-square" alt="GitHub Stars" />
  </a>
  <a href="https://github.com/danvasquesc/advpl_references/network/members">
    <img src="https://img.shields.io/github/forks/danvasquesc/advpl_references?style=flat-square" alt="GitHub Forks" />
  </a>
  <a href="https://github.com/danvasquesc/advpl_references/commits/main/">
    <img src="https://img.shields.io/github/last-commit/danvasquesc/advpl_references?style=flat-square" alt="Última atualização" />
  </a>
</p>

---

## Sobre o projeto

O **ADVPL References** é um projeto independente criado para centralizar referências técnicas, funções nativas, estruturas de dados, comandos e exemplos de desenvolvimento em ADVPL no ecossistema TOTVS Protheus.

A iniciativa surgiu da dificuldade de encontrar conteúdos sobre ADVPL de maneira organizada e centralizada. Por ser uma linguagem bastante específica do ecossistema Protheus, suas documentações e exemplos muitas vezes estão distribuídos entre diferentes sites, fóruns, blogs e materiais de estudo.

O objetivo deste repositório é reunir esses conhecimentos em um único lugar, facilitando consultas técnicas, o aprendizado de novas funcionalidades e o desenvolvimento de customizações.

O projeto é utilizado como base de consulta no dia a dia de desenvolvimento e recebe atualizações frequentes, conforme novos conhecimentos, funções e exemplos são adquiridos.

---

## Sumário

- [Objetivos](#objetivos)
- [Categorias](#categorias)
- [Padronização dos fontes](#padronização-dos-fontes)
- [Como utilizar](#como-utilizar)
- [Tecnologias e ferramentas](#tecnologias-e-ferramentas)
- [Atualizações](#atualizações)
- [Contribuindo](#contribuindo)
- [Referências](#referências)
- [Considerações importantes](#considerações-importantes)
- [Créditos e direitos autorais](#créditos-e-direitos-autorais)
- [Autor](#autor)

---

## Objetivos

- Centralizar conhecimentos relacionados ao desenvolvimento em ADVPL;
- Facilitar a consulta de funções nativas e recursos do Protheus;
- Documentar estruturas de dados, comandos, métodos e classes;
- Disponibilizar exemplos práticos de utilização;
- Auxiliar na resolução de problemas durante o desenvolvimento;
- Incentivar a utilização de boas práticas de programação;
- Compartilhar conhecimento com a comunidade de desenvolvedores ADVPL.

## Categorias

O repositório está organizado em diretórios temáticos, permitindo localizar rapidamente os conteúdos de acordo com a necessidade de desenvolvimento.

| Categoria | Descrição |
|-----------|-----------|
| [Arquivos](./arquivos/) | Criação, leitura, gravação e manipulação de arquivos e diretórios. |
| [Arrays](./array/) | Estruturas de dados, inclusão, exclusão, busca, ordenação e manipulação de arrays. |
| [Avisos e Alertas](./avisos_alertas/) | Mensagens informativas, alertas, erros, confirmações e logs. |
| [Banco de Dados](./banco_de_dados/) | Manipulação de registros, tabelas, índices, parâmetros, consultas SQL e transações. |
| [Cadastros](./cadastros/) | Desenvolvimento e manutenção de rotinas de cadastro. |
| [Data e Hora](./data_hora/) | Conversão, formatação e operações envolvendo datas e horários. |
| [Exemplos de Comandos](./exemplos_comandos/) | Comandos, estruturas de controle e recursos da linguagem ADVPL. |
| [Funcionalidades](./funcionalidades/) | Interação com o sistema operacional e recursos auxiliares. |
| [Funções Diversas](./funcoes_diversas/) | Funções de uso geral, comunicação, processamento e operações auxiliares. |
| [Funções Internas](./funcoes_internas/) | Funções internas utilizadas em processos específicos do Protheus. |
| [Grids](./grids/) | Criação, configuração e manipulação de grids. |
| [Integração com Office](./integracao_office/) | Integração com aplicações do Microsoft Office. |
| [Manipulação de Texto](./manipulacao_texto/) | Tratamento, conversão, pesquisa e formatação de strings. |
| [MVC](./mvc/) | Desenvolvimento utilizando a arquitetura Model-View-Controller. |
| [Pontos de Entrada](./pontos_de_entrada/) | Customização e extensão das rotinas padrões do Protheus. |
| [Réguas de Processamento](./reguas_de_processamento/) | Indicadores de progresso e acompanhamento de processamentos. |
| [Relatórios](./relatorios/) | Desenvolvimento, impressão e exportação de relatórios e etiquetas. |
| [Rotinas Automáticas](./rotinas_automaticas/) | Execução automática de rotinas padrões utilizando ExecAuto. |
| [Telas e Objetos Gráficos](./telas_e_objetos_graficos/) | Interfaces gráficas, browses, botões e componentes visuais. |
| [Validações](./validacoes/) | Verificação de condições, campos, registros e contextos de execução. |
| [Valores Numéricos](./valores_numericos/) | Manipulação, conversão e operações com valores numéricos. |
| [Web Services](./webservices/) | APIs REST, serviços SOAP e integrações externas. |

> As categorias serão preenchidas progressivamente. Alguns diretórios ainda estão em fase de documentação.

## Padronização dos fontes

Os conteúdos são armazenados em arquivos `.prw`, organizados individualmente por função, comando, método, classe ou assunto.

Cada fonte segue um padrão de documentação **ProtheusDOC**, buscando manter consistência, clareza e facilidade de leitura.

| Seção | Descrição |
|-------|-----------|
| **Função** | Identificação da função ou recurso documentado. |
| **Objetivo** | Finalidade e contexto de utilização. |
| **Sintaxe** | Estrutura de chamada da função. |
| **Parâmetros** | Descrição dos argumentos utilizados. |
| **Retorno** | Tipo e comportamento do retorno. |
| **Observações** | Boas práticas, limitações e cuidados técnicos. |
| **Exemplos** | Demonstrações práticas de utilização. |
| **Resultado esperado** | Comportamento esperado após a execução do exemplo. |

### Exemplo de documentação

```advpl
/*/{Protheus.doc}
Função: aAdd()
Objetivo: Adicionar um elemento ao final de um array.
Sintaxe: aAdd(aArray, xElemento)
Parâmetros:
- aArray: Array que receberá o elemento.
- xElemento: Elemento que será adicionado.
Retorno: Elemento adicionado ao array.
Observações:
- Aumenta automaticamente o tamanho do array.
- Permite adicionar elementos de diferentes tipos.
- Não é necessário redimensionar o array antes da inclusão.
/*/

#Include "Protheus.ch"

// --------------------------------------------------
// Exemplo 1: Adicionando elementos em um array
// --------------------------------------------------
User Function zAdd01()
    Local aDados := {}

    aAdd(aDados, "ADVPL")
    aAdd(aDados, "Protheus")
    aAdd(aDados, "TOTVS")

    MsgInfo(aDados[1], "Atenção")

    // Resultado esperado: ADVPL.

Return
```

## Como utilizar

Os conteúdos podem ser consultados diretamente pelo GitHub ou através de uma cópia local do repositório.

### Consulta pelo GitHub

Acesse a categoria correspondente ao assunto desejado e selecione o arquivo `.prw` da função ou recurso que deseja consultar.

Também é possível utilizar a pesquisa do GitHub para localizar funções, métodos e exemplos específicos.

### Consulta pelo Visual Studio Code

Clone o repositório:

```bash
git clone https://github.com/danvasquesc/advpl_references.git
```

Acesse o diretório:

```bash
cd advpl_references
```

Abra o projeto no Visual Studio Code:

```bash
code .
```

Para receber as atualizações do repositório:

```bash
git pull origin main
```

Utilize os recursos de pesquisa do VS Code para localizar rapidamente os conteúdos:

| Atalho | Funcionalidade |
|--------|----------------|
| `Ctrl + P` | Localizar arquivos pelo nome. |
| `Ctrl + F` | Pesquisar dentro do arquivo atual. |
| `Ctrl + Shift + F` | Pesquisar em todo o repositório. |

Não é necessário compilar os fontes para consultar a documentação e os exemplos.

## Tecnologias e ferramentas

- ADVPL (Advanced Protheus Language);
- TOTVS Protheus ERP;
- TL++;
- SQL;
- ProtheusDOC;
- Visual Studio Code;
- Git;
- GitHub.

## Atualizações

O ADVPL References é um projeto em constante evolução, com atualizações realizadas frequentemente.

As atualizações incluem:

- Documentação de novas funções nativas;
- Inclusão de exemplos práticos;
- Documentação de pontos de entrada;
- Revisão e padronização dos fontes existentes;
- Correções e melhorias técnicas;
- Inclusão de novos conhecimentos adquiridos durante o desenvolvimento.

Acompanhe o histórico de atualizações na página de [commits](https://github.com/danvasquesc/advpl_references/commits/main/).

## Contribuindo

Contribuições da comunidade são bem-vindas.

Caso encontre alguma informação incorreta, tenha sugestões de melhoria ou queira compartilhar uma nova referência técnica, utilize os recursos de [Issues](https://github.com/danvasquesc/advpl_references/issues) ou [Pull Requests](https://github.com/danvasquesc/advpl_references/pulls).

Ao contribuir, procure manter:

- O padrão de documentação dos fontes;
- A organização por categorias;
- A clareza dos comentários e exemplos;
- As referências e os créditos dos materiais utilizados;
- As boas práticas de desenvolvimento e segurança.

Não inclua informações confidenciais, credenciais, dados empresariais ou códigos proprietários sem autorização.

## Referências

Os conteúdos deste repositório são elaborados a partir de estudos, experiências práticas de desenvolvimento e referências técnicas disponíveis na comunidade ADVPL.

Principais fontes de conhecimento:

- [TOTVS Developer Network - TDN](https://tdn.totvs.com/);
- [Central de Atendimento TOTVS](https://centraldeatendimento.totvs.com/);
- Estudos e anotações pessoais;
- Experiências práticas de desenvolvimento no TOTVS Protheus.

## Considerações importantes

> [!IMPORTANT]
> Este repositório possui finalidade educacional e de consulta técnica. Não se trata de uma aplicação completa ou de um projeto destinado à compilação integral.

Os exemplos devem ser analisados e adaptados de acordo com as necessidades de cada ambiente.

- Algumas funções podem apresentar comportamentos diferentes conforme a versão do Protheus.
- Funções internas podem sofrer alterações entre releases.
- Exemplos de manipulação do banco de dados exigem atenção especial.
- Nem todos os exemplos foram submetidos a testes de execução.
- Sempre valide os códigos em ambiente de homologação antes de utilizá-los em produção.

Este projeto não substitui a documentação oficial da TOTVS.

## Créditos e direitos autorais

O ADVPL References é um projeto independente de estudo, documentação e compartilhamento de conhecimento.

Os materiais de terceiros pertencem aos seus respectivos autores. Sua utilização, adaptação e redistribuição devem respeitar as licenças e os direitos autorais aplicáveis. TOTVS, Protheus e demais marcas mencionadas pertencem aos seus respectivos titulares Este repositório não possui vínculo oficial com a TOTVS.

## Autor

Desenvolvido e mantido por **Dan Vasques**.

---

<p align="center">
  Se este repositório foi útil para você, considere deixar uma estrela ⭐
</p>

<p align="center">
  <strong>Conhecimento compartilhado é conhecimento multiplicado.</strong>
</p>
