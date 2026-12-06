:- dynamic sintoma_pc/1.
:- dynamic sintoma_psico/1.
:- dynamic sintoma_pet/1.

perguntar(Pergunta) :-
    write(Pergunta), write(' (s/n): '), read(Resp), Resp == s.

limpar_sintomas :-
    retractall(sintoma_pc(_)),
    retractall(sintoma_psico(_)),
    retractall(sintoma_pet(_)).

coletar_pc :-
    (perguntar('Computador nao liga') -> assert(sintoma_pc(nao_liga)); true),
    (perguntar('Nao acende nenhum LED') -> assert(sintoma_pc(sem_leds)); true),
    (perguntar('Reinicia sozinho') -> assert(sintoma_pc(reinicia_sozinho)); true),
    (perguntar('Faz muito barulho') -> assert(sintoma_pc(barulho_estranho)); true),
    (perguntar('Computador esta lento') -> assert(sintoma_pc(lento)); true),
    (perguntar('Tela azul aparece frequentemente') -> assert(sintoma_pc(tela_azul)); true),
    (perguntar('Wi-Fi nao funciona') -> assert(sintoma_pc(wifi_nao_funciona)); true).

diagnostico_pc(fonte_queimada) :- sintoma_pc(nao_liga), sintoma_pc(sem_leds).
diagnostico_pc(superaquecimento) :- sintoma_pc(reinicia_sozinho), sintoma_pc(barulho_estranho).
diagnostico_pc(pouca_memoria) :- sintoma_pc(lento), sintoma_pc(tela_azul).
diagnostico_pc(drivers_corrompidos) :- sintoma_pc(wifi_nao_funciona).

solucao_pc(fonte_queimada, 'Verificar ou substituir a fonte de alimentacao.').
solucao_pc(superaquecimento, 'Limpar cooler e trocar pasta termica.').
solucao_pc(pouca_memoria, 'Adicionar mais memoria RAM.').
solucao_pc(drivers_corrompidos, 'Atualizar ou reinstalar os drivers da placa de rede.').

resultado_pc :-
    diagnostico_pc(D), solucao_pc(D, S),
    nl, write('Diagnostico: '), write(D), nl,
    write('Solucao: '), write(S), nl, fail.
resultado_pc :-
    \+ diagnostico_pc(_),
    write('Nenhum diagnostico encontrado.'), nl.
resultado_pc :- write('Consulta finalizada.'), nl.

consulta_pc :- limpar_sintomas, coletar_pc, resultado_pc.

coletar_psico :-
    (perguntar('Sente ansiedade frequentemente') -> assert(sintoma_psico(ansiedade)); true),
    (perguntar('Tem insonia') -> assert(sintoma_psico(insonia)); true),
    (perguntar('Sente estresse constante') -> assert(sintoma_psico(estresse)); true),
    (perguntar('Sente tristeza persistente') -> assert(sintoma_psico(tristeza)); true).

diagnostico_psico(ansiedade_leve) :- sintoma_psico(ansiedade).
diagnostico_psico(ansiedade_moderada) :- sintoma_psico(ansiedade), sintoma_psico(insonia).
diagnostico_psico(ansiedade_alta) :- sintoma_psico(ansiedade), sintoma_psico(insonia), sintoma_psico(estresse).
diagnostico_psico(indicativo_depressivo) :- sintoma_psico(tristeza), sintoma_psico(insonia).

solucao_psico(ansiedade_leve, 'Praticar exercicios de respiracao e relaxamento.').
solucao_psico(ansiedade_moderada, 'Buscar acompanhamento psicologico.').
solucao_psico(ansiedade_alta, 'Encaminhamento para avaliacao especializada.').
solucao_psico(indicativo_depressivo, 'Procurar acompanhamento psicologico e avaliacao profissional.').

resultado_psico :-
    diagnostico_psico(D), solucao_psico(D, S),
    nl, write('Diagnostico: '), write(D), nl,
    write('Orientacao: '), write(S), nl, fail.
resultado_psico :-
    \+ diagnostico_psico(_),
    write('Nenhum diagnostico encontrado.'), nl.
resultado_psico :- write('Consulta finalizada.'), nl.

consulta_psico :- limpar_sintomas, coletar_psico, resultado_psico.

coletar_pet :-
    (perguntar('O animal esta com febre') -> assert(sintoma_pet(febre)); true),
    (perguntar('O animal esta vomitando') -> assert(sintoma_pet(vomito)); true),
    (perguntar('O animal esta sem apetite') -> assert(sintoma_pet(falta_apetite)); true).

diagnostico_pet(possivel_infeccao) :- sintoma_pet(febre), sintoma_pet(falta_apetite).
diagnostico_pet(problema_digestivo) :- sintoma_pet(vomito), sintoma_pet(falta_apetite).

solucao_pet(possivel_infeccao, 'Levar ao veterinario para avaliacao.').
solucao_pet(problema_digestivo, 'Monitorar hidratacao e procurar veterinario.').

resultado_pet :-
    diagnostico_pet(D), solucao_pet(D, S),
    nl, write('Diagnostico: '), write(D), nl,
    write('Solucao: '), write(S), nl, fail.
resultado_pet :-
    \+ diagnostico_pet(_),
    write('Nenhum diagnostico encontrado.'), nl.
resultado_pet :- write('Consulta finalizada.'), nl.

consulta_pet :- limpar_sintomas, coletar_pet, resultado_pet.

menu :-
    writeln('Sistema especialista multidominio'),
    writeln('1 - Problemas em computadores'),
    writeln('2 - Orientacao psicologica (demonstracao academica)'),
    writeln('3 - Sintomas veterinarios (demonstracao academica)'),
    writeln('0 - Sair'),
    read(Opcao), executar(Opcao).

executar(1) :- consulta_pc, menu.
executar(2) :- consulta_psico, menu.
executar(3) :- consulta_pet, menu.
executar(0) :- writeln('Encerrado.').
executar(_) :- writeln('Opcao invalida.'), menu.
