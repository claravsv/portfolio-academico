# Relatório — Ambientes Computacionais e Conectividade

Versão textual revisada do relatório enviado. Os números de matrícula foram removidos para proteger identificadores pessoais.

<PARSED TEXT FOR PAGE: 1 / 8>
Ambientes Computacionais e
      Conectividade
                  Relatório


                       Autores:
     Brenda Gomes Vilaronga da Silva - [matrícula omitida]
          Enzo Maia Guerreiro - [matrícula omitida]

        Maria Clara Oliveira Silva - [matrícula omitida]
      Rebeca Florêncio de Carvalho - [matrícula omitida]

               Wu Jia Ling - [matrícula omitida]
Yan Jefferson Mendes Negreiros dos Santos - [matrícula omitida]




                      Salvador- BA




                       12/11/2025


                           1
<PARSED TEXT FOR PAGE: 2 / 8>
2
<PARSED TEXT FOR PAGE: 3 / 8>
                                     Aprovação



Brenda Gomes Vilaronga da Silva                 16/11/2025 ____________________________

Enzo Maia Guerreiro                             16/11/2025 ____________________________

Maria Clara Oliveira Silva                      16/11/2025 ____________________________

Rebeca Florêncio de Carvalho                    16/11/2025 ____________________________

Wu Jia Ling                                     16/11/2025 ____________________________

Yan Jefferson Mendes Negreiros dos Santos       16/11/2025 ____________________________




                                            3
<PARSED TEXT FOR PAGE: 4 / 8>
                                                    Sumário

Aprovação ................................................................................................................. 2

Sumário..................................................................................................................... 3

Objetivos deste relatório ............................................................................................... 4

Projeto ...................................................................................................................... 5

Visão geral deste documento .......................................................................................... 6




                             Objetivos deste relatório
                                                               4
<PARSED TEXT FOR PAGE: 5 / 8>
      O objetivo deste relatório seria apresentar uma visão geral detalhada
de cada parte realizada no projeto A3, permitindo compreender não apenas
as etapas realizadas, mas também a lógica por trás das decisões tomadas
ao longo do desenvolvimento, bem como a forma como cada atividade
colaborada para o escopo dos resultados propostos e para o planejamento
geral do projeto, garantindo que todas as etapas sejam realizadas de
maneira coerente, eficiente e em conformidade com os objetivos definidos
desde o planejamento.




                               Projeto
                                     5
<PARSED TEXT FOR PAGE: 6 / 8>
Visão geral deste relatório
             6
<PARSED TEXT FOR PAGE: 7 / 8>
A topologia em análise representa uma infraestrutura de rede multissegmentada
composta por roteadores, switches, servidores, estações de trabalho e dispositivos IoT.
O ambiente foi projetado para demonstrar a integração entre redes cabeadas
tradicionais, enlaces WAN e uma sub-rede sem fio dedicada à automação.

> Core da Rede e Infraestrutura de Roteamento

O núcleo da rede é constituído por seis roteadores (Router0 a Router5), interligados por
enlaces ponto a ponto, formando um backbone com múltiplas rotas. As conexões entre
os roteadores utilizam redes seriais /30, representadas pelos enlaces em vermelho.
Essas conexões inter-Roteadores suportam diferentes blocos de endereçamento, como
158.0.0.0/30, 159.0.0.0/30, 160.0.0.0/30, 171.0.0.0/30, 172.0.0.0/30 e outros.

Essa malha permite que o tráfego seja distribuído de forma eficiente entre os
segmentos, oferecendo redundância e garantindo maior resiliência. Cada roteador
mantém tabelas de rotas consistentes para assegurar a comunicação entre todos os
subdomínios da rede.

> Segmentos Locais Cabeados

Conectados aos roteadores centrais encontram-se diversos switches do modelo 2960-
24TT, responsáveis por agregar servidores e estações de trabalho. Esses switches
formam redes locais (LANs) distintas, permitindo segmentação e controle de tráfego.

• Switch 1: conectado ao Router0, interliga o Server0 e o PC0.
• Switch 2: conectado ao Router5, integra o Server2 e o PC2.
• Switch 3: conectado ao Router2, conecta o Server3 e outros dispositivos locais.
• Switch 4: conectado ao Router3, suporta o Server1 e o PC1.

Cada LAN está configurada com endereços IP específicos e isolados, permitindo
comunicação interna e acesso ao backbone da rede por meio do roteador
correspondente.

> Infraestrutura de Servidores e Estações de Trabalho

O ambiente inclui quatro servidores (Server0, Server1, Server2 e Server3), distribuídos
estrategicamente entre diferentes segmentos. Eles representam serviços corporativos
essenciais, como armazenamento, aplicações internas, banco de dados ou serviços de
autenticação, dependendo da finalidade do projeto.



                                           7
<PARSED TEXT FOR PAGE: 8 / 8>
As estações de trabalho (PC0, PC1 e PC2) estão conectadas aos switches locais,
representando usuários finais operando a partir de diferentes pontos da rede.

> Segmento IoT e Rede Sem Fio

À direita da topologia, um roteador sem fio WRT300N estabelece uma sub-rede
dedicada a dispositivos IoT. Essa rede utiliza tecnologia Wi-Fi para conectar
equipamentos automatizados, incluindo:

• Porta de garagem (IoT0)
• Sistema de irrigação (IoT2)
• Ar-condicionado (IoT1)
• Ventilador inteligente (IoT3)

O roteador wireless atua como gateway desses dispositivos, permitindo que eles se
comuniquem com o restante da infraestrutura cabeada. Esse segmento ilustra a
interação entre redes tradicionais e dispositivos de automação inteligente, destacando
a expansão do escopo das redes corporativas para incluir sistemas IoT.

> Considerações Gerais da Arquitetura

A topologia demonstra um ambiente abrangente, com:

• Integração entre redes LAN, WAN e Wi-Fi
• Múltiplos roteadores interconectados, simulando um backbone corporativo
• Segmentação entre departamentos ou serviços
• Redundância de caminhos entre roteadores
• Inclusão de dispositivos IoT como parte de uma rede híbrida moderna

O projeto evidencia uma infraestrutura capaz de suportar comunicação corporativa,
serviços distribuídos e automação, mantendo organização lógica e separação
adequada entre diferentes domínios da rede.




                                           8