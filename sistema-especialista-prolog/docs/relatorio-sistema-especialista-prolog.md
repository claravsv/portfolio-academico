# Relatório — Sistema Especialista Multidomínio

Versão textual revisada do relatório enviado. Os números de matrícula dos integrantes foram removidos para proteger identificadores pessoais.

<PARSED TEXT FOR PAGE: 1 / 9>
 RELATÓRIO DE REGISTRO DE RESULTADOS DE ATIVIDADES PRÁTICAS

Discente: Brenda Gomes Vilaronga da Silva                Matrícula: [matrícula omitida]

Discente: Enzo Maia Guerreiro Pereira                     Matrícula: [matrícula omitida]

Discente: Maria Clara Oliveira Silva                      Matrícula: [matrícula omitida]

Discente: Rebeca Florencio de Carvalho                    Matrícula: [matrícula omitida]

Discente: Wu Jia Ling                                     Matrícula: [matrícula omitida]

Discente: Yan Jefferson Mendes Negreiros dos Santos       Matrícula: [matrícula omitida]


TÍTULO DO EXPERIMENTO:

Desenvolvimento de um sistema multidomínio para problemas em computadores,
psicologia e medicina veterinário.


MATERIAIS UTILIZADOS:


Word
Swish



DESCRIÇÃO DO PROCEDIMENTO EXPERIMENTAL


O experimento teve como objetivo desenvolver e testar um sistema especialista utilizando
a linguagem Prolog. O sistema foi projetado para realizar análises em três domínios
distintos: problemas relacionados a computadores, psicologia e medicina
veterinária.
Na etapa inicial do desenvolvimento, foram criados predicados dinâmicos responsáveis
pelo armazenamento temporário das informações fornecidas pelo usuário. Essa
abordagem permitiu registrar e remover sintomas durante a execução do programa,
garantindo que cada consulta fosse realizada de forma independente.
Antes da realização de uma nova análise, o sistema executava uma rotina de limpeza dos
dados armazenados anteriormente por meio do predicado limpar_sintomas. Esse
<PARSED TEXT FOR PAGE: 2 / 9>
procedimento evitava que informações de consultas passadas influenciassem os
resultados obtidos posteriormente.
Para verificar o funcionamento do sistema, foram realizados testes nos três módulos
implementados.


Módulo de Computadores

Neste módulo, o sistema fazia perguntas relacionadas a falhas comuns em
computadores, incluindo problemas de inicialização, ausência de sinais luminosos,
reinicializações inesperadas, ruídos excessivos, lentidão, ocorrência de tela azul e falhas
na conexão sem fio.
As respostas positivas eram registradas na base de fatos utilizando o predicado
assert/1. Após a coleta das informações, as regras de inferência analisavam os
sintomas cadastrados e determinavam possíveis causas para o problema apresentado.
Quando um diagnóstico era identificado, o sistema exibia também uma recomendação de
solução correspondente.


Módulo Psicológico

O módulo psicológico coletava informações relacionadas a sintomas como ansiedade,
insônia, estresse e tristeza persistente. Com base nas combinações desses sintomas, o
sistema avaliava possíveis níveis de ansiedade ou sinais associados a quadros
depressivos.
Após a análise, eram fornecidas orientações adequadas para cada situação, incluindo
práticas de relaxamento, busca por acompanhamento psicológico ou encaminhamento
para avaliação especializada.


Módulo Veterinário

No módulo veterinário, o sistema solicitava informações sobre sintomas observados em
animais de estimação, como febre, vômito e falta de apetite.
As respostas registradas eram comparadas às regras presentes na base de
conhecimento, permitindo identificar possíveis infecções ou problemas digestivos. Em
seguida, o sistema apresentava recomendações voltadas ao acompanhamento e à
avaliação veterinária.
<PARSED TEXT FOR PAGE: 3 / 9>
Validação do Sistema

A validação foi realizada por meio da execução de diversos cenários de teste, utilizando
diferentes combinações de sintomas em cada módulo. O objetivo foi verificar se os
diagnósticos e orientações apresentados correspondiam às regras previamente definidas.
Também foram executados testes com respostas que não atendiam a nenhuma regra de
diagnóstico, confirmando que o sistema retornava corretamente a mensagem informando
a ausência de resultados.
Os testes demonstraram que o mecanismo de inferência funcionou adequadamente,
sendo capaz de analisar os sintomas fornecidos, identificar padrões previamente
estabelecidos e apresentar diagnósticos e recomendações compatíveis com a base de
conhecimento implementada.




RESULTADOS OBTIDOS


Após a implementação e realização dos testes, verificou-se que o sistema especialista foi
capaz de executar corretamente o processo de coleta de informações, armazenamento
de sintomas e aplicação das regras de inferência definidas na base de conhecimento.
No módulo de problemas em computadores, o sistema identificou adequadamente
situações relacionadas a falhas de hardware e software, apresentando diagnósticos como
fonte de alimentação defeituosa, superaquecimento, insuficiência de memória RAM e
problemas em drivers de rede, juntamente com as respectivas recomendações de
solução.
No módulo de psicologia, o sistema conseguiu reconhecer diferentes níveis de ansiedade
e possíveis indicativos depressivos a partir das combinações de sintomas fornecidas pelo
usuário. As orientações apresentadas foram compatíveis com as regras estabelecidas,
sugerindo desde técnicas de relaxamento até a busca por acompanhamento profissional
especializado.
No módulo de medicina veterinária, o sistema identificou corretamente possíveis
infecções e problemas digestivos em animais de estimação, fornecendo recomendações
<PARSED TEXT FOR PAGE: 4 / 9>
para monitoramento dos sintomas e encaminhamento ao médico-veterinário quando
necessário.
Também foram realizados testes utilizando combinações de respostas que não
correspondiam a nenhuma regra cadastrada. Nesses casos, o sistema retornou a
mensagem informando que nenhum diagnóstico foi encontrado, demonstrando que o
mecanismo de inferência evitou conclusões inadequadas.
Os resultados obtidos demonstraram que o sistema funcionou conforme o esperado,
sendo capaz de analisar os sintomas informados pelo usuário, relacioná-los às regras da
base de conhecimento e fornecer diagnósticos e orientações coerentes para cada
domínio de aplicação.




REFERÊNCIAS BIBLIOGRÁFICAS


https://clinivet.com.br/doencas-comuns-em-caes-e-gatos/
https://cmtecnologias.com/pecas-de-computador-que-mais-dao-problema/
https://www.kingston.com/br/blog/gaming/top-10-pc-build-mistakes-beginners-make
https://luiscarlosinformatica.com/quais-sao-as-pecas-de-computador-que-mais-dao-
problema/
https://www.psicologo.com.br/blog/psicologia/
https://dcm.ffclrp.usp.br/~augusto/teaching/ia/IA-Prolog-Introducao-Tutorial.pdf
https://youtu.be/omLANiMqbuY?si=E6RHOXsiPWXEsASH
<PARSED TEXT FOR PAGE: 5 / 9>
CODIGO EM PROLOG:
:- dynamic sintoma_pc/1.
:- dynamic sintoma_psico/1.
:- dynamic sintoma_pet/1.

perguntar(Pergunta) :-
write(Pergunta),
write(' (s/n): '),
read(Resp),
Resp == s.

limpar_sintomas :-
retractall(sintoma_pc(_)),
retractall(sintoma_psico(_)),
retractall(sintoma_pet(_)).

coletar_pc :-
( perguntar('Computador nao liga')
-> assert(sintoma_pc(nao_liga))
; true
),

( perguntar('Nao acende nenhum LED')
  -> assert(sintoma_pc(sem_leds))
  ; true
),

( perguntar('Reinicia sozinho')
  -> assert(sintoma_pc(reinicia_sozinho))
  ; true
),

( perguntar('Faz muito barulho')
  -> assert(sintoma_pc(barulho_estranho))
  ; true
),

( perguntar('Computador esta lento')
  -> assert(sintoma_pc(lento))
  ; true
),

( perguntar('Tela azul aparece frequentemente')
<PARSED TEXT FOR PAGE: 6 / 9>
  -> assert(sintoma_pc(tela_azul))
  ; true
),

( perguntar('Wi-Fi nao funciona')
  -> assert(sintoma_pc(wifi_nao_funciona))
  ; true
).

diagnostico_pc(fonte_queimada) :-
sintoma_pc(nao_liga),
sintoma_pc(sem_leds).

diagnostico_pc(superaquecimento) :-
sintoma_pc(reinicia_sozinho),
sintoma_pc(barulho_estranho).

diagnostico_pc(pouca_memoria) :-
sintoma_pc(lento),
sintoma_pc(tela_azul).

diagnostico_pc(drivers_corrompidos) :-
sintoma_pc(wifi_nao_funciona).

solucao_pc(fonte_queimada,
'Verificar ou substituir a fonte de alimentacao.').

solucao_pc(superaquecimento,
'Limpar cooler e trocar pasta termica.').

solucao_pc(pouca_memoria,
'Adicionar mais memoria RAM.').

solucao_pc(drivers_corrompidos,
'Atualizar ou reinstalar os drivers da placa de rede.').

resultado_pc :-
diagnostico_pc(D),
solucao_pc(D,S),
nl,
write('Diagnostico: '), write(D), nl,
write('Solucao: '), write(S), nl,
fail.

resultado_pc :-
  \+ diagnostico_pc(_),
<PARSED TEXT FOR PAGE: 7 / 9>
  write('Nenhum diagnostico encontrado.'), nl.

resultado_pc :-
write('Consulta finalizada.'), nl.

consulta_pc :-
limpar_sintomas,
coletar_pc,
resultado_pc.

coletar_psico :-
( perguntar('Sente ansiedade frequentemente')
-> assert(sintoma_psico(ansiedade))
; true
),

( perguntar('Tem insonia')
  -> assert(sintoma_psico(insonia))
  ; true
),

( perguntar('Sente estresse constante')
  -> assert(sintoma_psico(estresse))
  ; true
),

( perguntar('Sente tristeza persistente')
  -> assert(sintoma_psico(tristeza))
  ; true
).

diagnostico_psico(ansiedade_leve) :-
sintoma_psico(ansiedade).

diagnostico_psico(ansiedade_moderada) :-
sintoma_psico(ansiedade),
sintoma_psico(insonia).

diagnostico_psico(ansiedade_alta) :-
sintoma_psico(ansiedade),
sintoma_psico(insonia),
sintoma_psico(estresse).

diagnostico_psico(indicativo_depressivo) :-
sintoma_psico(tristeza),
sintoma_psico(insonia).
<PARSED TEXT FOR PAGE: 8 / 9>
solucao_psico(ansiedade_leve,
'Praticar exercicios de respiracao e relaxamento.').

solucao_psico(ansiedade_moderada,
'Buscar acompanhamento psicologico.').

solucao_psico(ansiedade_alta,
'Encaminhamento para avaliacao especializada.').

solucao_psico(indicativo_depressivo,
'Procurar acompanhamento psicologico e avaliacao profissional.').

resultado_psico :-
diagnostico_psico(D),
solucao_psico(D,S),
nl,
write('Diagnostico: '), write(D), nl,
write('Orientacao: '), write(S), nl,
fail.

resultado_psico :-
  \+ diagnostico_psico(_),
  write('Nenhum diagnostico encontrado.'), nl.

resultado_psico :-
write('Consulta finalizada.'), nl.

consulta_psico :-
limpar_sintomas,
coletar_psico,
resultado_psico.

coletar_pet :-
( perguntar('O animal esta com febre')
-> assert(sintoma_pet(febre))
; true
),

( perguntar('O animal esta vomitando')
  -> assert(sintoma_pet(vomito))
  ; true
),

( perguntar('O animal esta sem apetite')
  -> assert(sintoma_pet(falta_apetite))
<PARSED TEXT FOR PAGE: 9 / 9>
  ; true
).

diagnostico_pet(possivel_infeccao) :-
sintoma_pet(febre),
sintoma_pet(falta_apetite).

diagnostico_pet(problema_digestivo) :-
sintoma_pet(vomito),
sintoma_pet(falta_apetite).

solucao_pet(possivel_infeccao,
'Levar ao veterinario para avaliacao.').

solucao_pet(problema_digestivo,
'Monitorar hidratacao e procurar veterinario.').

resultado_pet :-
diagnostico_pet(D),
solucao_pet(D,S),
nl,
write('Diagnostico: '), write(D), nl,
write('Solucao: '), write(S), nl,
fail.

resultado_pet :-
  \+ diagnostico_pet(_),
  write('Nenhum diagnostico encontrado.'), nl.

resultado_pet :-
write('Consulta finalizada.'), nl.

consulta_pet :-
limpar_sintomas,
coletar_pet,
resultado_pet.