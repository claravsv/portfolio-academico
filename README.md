# Portfólio acadêmico

Repositório público para reunir projetos acadêmicos e estudos práticos em banco de dados, desenvolvimento de sistemas, inteligência artificial, lógica e redes de computadores.

## Projetos

### 1. MedFlow — Gestão de clínica médica
Modelagem relacional e documentação de uma solução de gestão de pacientes, triagem e atendimento, com MySQL e aplicação web descrita em Python/Streamlit.

- [Documentação do projeto](medflow/README.md)
- [Script SQL](medflow/banco-de-dados/schema.sql)
- [Relatório técnico — versão textual revisada](medflow/docs/relatorio-tecnico-medflow.md)

### 2. Atendimento Automático A3 — Agentes de IA
Automação de atendimento com n8n, Google Forms/Sheets, roteamento por categoria, agente de IA e envio de respostas por Gmail.

- [Documentação do projeto e materiais externos](atendimento-automatico-a3/README.md)
- [Arquitetura e funcionamento do workflow](atendimento-automatico-a3/docs/arquitetura-workflow.md)
- [Relatório acadêmico — versão textual revisada](atendimento-automatico-a3/docs/relatorio-atendimento-automatico-a3.md)

### 3. Sistema Especialista Multidomínio — Prolog
Sistema baseado em regras para demonstrações em três domínios: computadores, psicologia e veterinária.

- [Documentação do projeto](sistema-especialista-prolog/README.md)
- [Código Prolog](sistema-especialista-prolog/src/sistema_especialista.pl)
- [Relatório da atividade — versão textual revisada](sistema-especialista-prolog/docs/relatorio-sistema-especialista-prolog.md)

### 4. Ambientes Computacionais e Conectividade
Relatório de uma topologia multissegmentada com roteadores, switches, servidores, estações de trabalho e dispositivos IoT.

- [Documentação do projeto](ambientes-computacionais-conectividade/README.md)
- [Relatório acadêmico — versão textual revisada](ambientes-computacionais-conectividade/docs/relatorio-ambientes-computacionais-e-conectividade.md)

## Privacidade e integridade dos materiais

Os relatórios publicados foram convertidos para Markdown e tiveram números de matrícula removidos para evitar expor identificadores pessoais de integrantes do grupo. O conteúdo textual e a autoria acadêmica foram preservados. O script SQL de MedFlow foi mantido exatamente como aprovado; a diferença entre o nome do banco no relatório (`medflow_db`) e no script (`usuport_db`) está documentada no README do projeto.

No Atendimento Automático A3, foram acrescentados os links externos fornecidos para o workflow, formulário e planilhas, além de uma documentação técnica baseada no relatório acadêmico. O arquivo JSON exportado do n8n não está disponível; portanto, o repositório não afirma conter o workflow executável. Links externos continuam sujeitos às permissões e configurações de privacidade das plataformas de origem.

O arquivo executável da topologia de rede não estava disponível entre os materiais revisados; por isso, o repositório publica o relatório e a documentação efetivamente disponíveis, sem afirmar que esse arquivo-fonte foi incluído.
