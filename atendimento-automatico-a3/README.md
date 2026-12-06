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

## Arquivos

- `docs/relatorio-atendimento-automatico-a3.md`: relatório acadêmico completo em versão textual revisada, derivada do documento enviado.

## Limites do material publicado

O arquivo de exportação do fluxo n8n não estava entre os arquivos disponíveis para revisão. Por isso, esta publicação documenta a arquitetura descrita no relatório, sem afirmar que o workflow executável foi incluído.
