# Arquitetura do workflow — Atendimento Automático A3

## Visão geral

O protótipo acadêmico automatiza o recebimento, a classificação e a resposta a solicitações de atendimento. Conforme descrito no relatório do projeto, o fluxo integra Google Forms, Google Sheets, n8n, um agente de IA conectado à API da OpenAI e Gmail.

## Etapas do processo

1. **Entrada:** uma pessoa preenche o formulário. As respostas são registradas em uma planilha do Google Sheets.
2. **Disparo:** o nó Google Sheets Trigger monitora a planilha e identifica a inclusão de uma nova solicitação.
3. **Classificação:** um nó Switch avalia a categoria selecionada e direciona o chamado para um dos setores descritos no projeto: Suporte, Financeiro ou Comercial.
4. **Geração da resposta:** o nó AI Agent recebe informações como nome, assunto e mensagem. O relatório identifica o modelo utilizado como `gpt-5-mini` e descreve a geração de uma resposta personalizada em português.
5. **Envio:** o nó Gmail utiliza o texto produzido pelo agente para enviar uma resposta ao endereço informado no chamado.
6. **Registro:** um nó Append Row grava na planilha o texto gerado e a confirmação do envio, mantendo um histórico do atendimento.

## Fluxo resumido

```text
Google Forms
    |
    v
Google Sheets (registro do chamado)
    |
    v
Google Sheets Trigger (n8n)
    |
    v
Switch (Suporte / Financeiro / Comercial)
    |
    v
AI Agent (resposta personalizada)
    |
    v
Gmail (envio da resposta)
    |
    v
Append Row (registro do resultado)
```

## Tecnologias citadas no projeto

- n8n para orquestração da automação;
- Google Forms para entrada das solicitações;
- Google Sheets para armazenamento e histórico;
- OpenAI API / AI Agent para geração de respostas;
- Gmail para envio das mensagens.

## Materiais externos

- [Abrir workflow no n8n](https://trabalhoa3uni.app.n8n.cloud/workflow/pcNVmOOTg8MSSx1y?projectId=AjCutowgZSYvvc9g)
- [Abrir formulário](https://docs.google.com/forms/d/e/1FAIpQLSfHSSQoP_KDtqTHPLpFEk6rYhAoH2ndS9jPFzA-jaOlFxSbLg/viewform?usp=publish-editor)
- [Planilha Google Sheets — material 1](https://docs.google.com/spreadsheets/d/1AAnSiohyODoTOv03HdPtFnT8A9np1nodzFam3quabdA/edit?usp=sharing)
- [Planilha Google Sheets — material 2](https://docs.google.com/spreadsheets/d/1uDaI-lxEH7UyHKuuSE2jbyI95uSJj3pIF1Gl95ZDAWs/edit?usp=sharing)

## Limitação do artefato

Esta documentação foi elaborada a partir da descrição do protótipo no relatório acadêmico e dos endereços fornecidos para os materiais externos. O arquivo JSON exportado do n8n não foi disponibilizado. Portanto, este documento registra a arquitetura e as etapas descritas, mas não substitui o workflow original nem permite importar ou executar a automação.

Os links externos podem exigir autenticação, permissões ou uma assinatura ativa. As configurações de compartilhamento são administradas diretamente nas plataformas de origem.
