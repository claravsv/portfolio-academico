# Atendimento Automático A3 — Agentes de IA

Projeto acadêmico que demonstra um fluxo automatizado de atendimento usando formulários, planilhas, regras de roteamento e um agente de inteligência artificial para elaborar respostas personalizadas.

## Fluxo documentado

1. O formulário recebe os dados do chamado.
2. A integração com Google Sheets registra a solicitação.
3. O n8n captura a nova linha e encaminha a demanda por categoria (Suporte, Financeiro ou Comercial) usando um nó Switch.
4. Um agente de IA, com modelo indicado no relatório como `gpt-5-mini`, analisa nome, assunto e mensagem e produz uma resposta.
5. O Gmail envia a resposta ao endereço informado.
6. O fluxo registra na planilha o texto gerado e a confirmação do envio.

## Tecnologias e serviços

- n8n
- Google Forms e Google Sheets
- Google Workspace / Gmail
- OpenAI API / AI Agent

## Materiais e demonstração

- [Workflow no n8n](https://trabalhoa3uni.app.n8n.cloud/workflow/pcNVmOOTg8MSSx1y?projectId=AjCutowgZSYvvc9g)
- [Formulário Google Forms](https://docs.google.com/forms/d/e/1FAIpQLSfHSSQoP_KDtqTHPLpFEk6rYhAoH2ndS9jPFzA-jaOlFxSbLg/viewform?usp=publish-editor)
- [Planilha Google Sheets — material 1](https://docs.google.com/spreadsheets/d/1AAnSiohyODoTOv03HdPtFnT8A9np1nodzFam3quabdA/edit?usp=sharing)
- [Planilha Google Sheets — material 2](https://docs.google.com/spreadsheets/d/1uDaI-lxEH7UyHKuuSE2jbyI95uSJj3pIF1Gl95ZDAWs/edit?usp=sharing)

Os links levam a serviços externos e continuam sujeitos às permissões definidas nas respectivas contas. A disponibilidade atual do workflow e dos documentos não é garantida por este repositório. Antes de manter planilhas acessíveis por link público, confirme que elas não exibem dados pessoais, respostas reais ou informações confidenciais.

## Documentação técnica

- [Descrição da arquitetura e do funcionamento do workflow](docs/arquitetura-workflow.md)
- [Relatório acadêmico — versão textual revisada](docs/relatorio-atendimento-automatico-a3.md)

## Limites e disponibilidade do código

O workflow foi desenvolvido no n8n, mas o arquivo de exportação JSON não está disponível para publicação. O endereço acima é um link para a interface do n8n, não uma cópia do código-fonte. Por isso, este repositório documenta o funcionamento descrito no relatório acadêmico, sem apresentar uma implementação reconstruída como se fosse o fluxo original.

O acesso ao workflow pode depender da disponibilidade da conta e do plano do serviço utilizado durante o desenvolvimento.
