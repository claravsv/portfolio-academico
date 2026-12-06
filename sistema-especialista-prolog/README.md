# Sistema Especialista Multidomínio — Prolog

Projeto acadêmico de sistema baseado em regras, desenvolvido em Prolog, com três módulos demonstrativos: análise de falhas comuns em computadores, orientação inicial relacionada a sintomas psicológicos e identificação de possíveis problemas veterinários.

## Arquivos
- `src/sistema_especialista.pl`: código Prolog organizado a partir do código incluído no relatório.
- `docs/relatorio-sistema-especialista-prolog.md`: relatório completo em versão textual revisada.

## Execução
Com SWI-Prolog instalado, abra o terminal na pasta do projeto e execute:

```bash
swipl -s src/sistema_especialista.pl
```

No prompt do Prolog, inicie com:

```prolog
?- menu.
```

## Aviso
Este é um protótipo didático baseado em regras fixas. As saídas dos módulos psicológico e veterinário não são diagnósticos médicos ou veterinários e não substituem avaliação profissional.

O código foi transcrito e organizado a partir do relatório; recomenda-se executar testes adicionais no SWI-Prolog e revisar as regras com a equipe antes de apresentá-lo como versão final.
