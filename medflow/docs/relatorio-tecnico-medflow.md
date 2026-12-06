# Relatório técnico — Sistema MedFlow

Versão textual revisada do relatório técnico enviado. Números de matrícula não foram encontrados no documento. O texto foi extraído do PDF para permitir leitura e consulta no repositório.

<PARSED TEXT FOR PAGE: 1 / 13>
                        UNIVERSIDADE SALVADOR – UNIFACS
                            CAMPUS TANCREDO NEVES
                     BACHARELADO EM CIÊNCIA DA COMPUTAÇÃO
                          BRENDA GOMES VILARONGA DA SILVA
                            ENZO MAIA GUERREIRO PEREIRA
                             MARIA CLARA OLIVEIRA SILVA
                           REBECA FLORENCIO DE CARVALHO
                      RONALD GABRIEL SANTANA VELOSO CONCEIÇÃO
                                     WU JIA LING

MEDFLOW: SISTEMA DE GESTÃO DE CLÍNICA MÉDICA, TRIAGEM
                   E ATENDIMENTO
    Modelagem Relacional, Infraestrutura Linux Virtualizada e Aplicação Web em Python
                                                 Relatório técnico apresentado à disciplina de Sistemas de
                                                 Banco de Dados do curso de Bacharelado em Ciência da
                                                 Computação da Universidade Salvador (UNIFACS), como
                                                 requisito parcial para obtenção de nota da Avaliação A3.
                                                 Orientador: Prof. Sérgio

                                            SALVADOR – BA
                                                 2026

1 INTRODUÇÃO
        Os Sistemas de Gerenciamento de Bancos de Dados (SGBDs) relacionais constituem a
base estrutural das aplicações corporativas e hospitalares contemporâneas, assegurando a
persistência, a consistência, a integridade referencial e a disponibilidade das informações
operacionais. No contexto de clínicas médicas e unidades de pronto-atendimento, o fluxo de
informações inicia-se no cadastramento do paciente, avança para a classificação de risco na
etapa de triagem e culmina no registro do atendimento clínico conduzido por um profissional
habilitado em determinada especialidade médica. Quando esses processos são realizados de
maneira fragmentada, em planilhas isoladas ou registros manuais, elevam-se os riscos de
duplicidade cadastral, perda de histórico clínico e morosidade na priorização de pacientes em
quadro agudo.


UNIFACS – Ciência da Computação | MedFlow                                                      Page 1 of 13
<PARSED TEXT FOR PAGE: 2 / 13>
        Diante desse cenário, o presente relatório técnico documenta o planejamento, a
modelagem, a implementação e a validação prática do sistema MedFlow, uma solução
integrada de gestão de clínica médica e triagem desenvolvida pela equipe como projeto
prático da disciplina. O trabalho abrange todo o ciclo de engenharia de dados e infraestrutura:
desde o levantamento de requisitos e o desenho do Modelo Entidade-Relacionamento (MER)
com cinco entidades normalizadas, passando pela configuração de um servidor Linux
dedicado em máquina virtual para hospedar o MySQL Server, até a construção de uma
aplicação web interativa em Python com Streamlit capaz de executar operações CRUD em
tempo real sobre o banco de dados.
2 OBJETIVOS
2.1 Objetivo Geral
        Projetar, implementar e validar um sistema integrado de gestão para clínica médica e
triagem denominado MedFlow, aplicando os fundamentos de modelagem relacional,
integridade referencial, linguagem SQL (DDL, DML e DQL) e administração de servidor de
banco de dados MySQL em ambiente Linux virtualizado, conectado a uma interface web
operacional.
2.2 Objetivos Específicos
      Estruturar o modelo conceitual e lógico do banco de dados da clínica médica
      contemplando cinco entidades principais (paciente, triagem, atendimento,
      medico e especialidade) e suas respectivas cardinalidades (1:N e 1:1);
      Implementar o esquema físico no SGBD MySQL aplicando restrições de integridade
      de domínio, chave primária (PRIMARY KEY), unicidade (UNIQUE) e integridade
      referencial (FOREIGN KEY);
      Provisionar e configurar uma infraestrutura cliente-servidor utilizando máquina virtual
      Linux (Ubuntu Server 26.04.1 LTS no Oracle VM VirtualBox) com comunicação
      em rede modo Bridge e redirecionamento de portas (3307 para 3306);
      Desenvolver consultas SQL estruturadas com múltiplas junções (INNER JOIN),
      ordenação dinâmica e filtragem por protocolo de urgência e identificação do paciente;
      Construir e validar uma aplicação web funcional em Python (Streamlit) integrada ao
      MySQL, bem como gerar o diagrama físico reverso por meio do MySQL
      Workbench.



UNIFACS – Ciência da Computação | MedFlow                                             Page 2 of 13
<PARSED TEXT FOR PAGE: 3 / 13>
3 FUNDAMENTAÇÃO TEÓRICA
        O desenvolvimento de sistemas de informação confiáveis apoia-se na separação clara
entre a camada de apresentação (interface com o usuário), a camada de lógica de aplicação e a
camada de persistência de dados. Essa arquitetura em camadas permite que múltiplas
ferramentas cliente — como aplicações web e ferramentas administrativas como o MySQL
Workbench — acessem simultaneamente o mesmo repositório centralizado de dados sem
comprometer a consistência das informações armazenadas.
3.1 Modelo Relacional e Integridade Referencial
        Proposto originalmente por Edgar F. Codd, o modelo relacional organiza os dados em
estruturas bidimensionais denominadas relações (tabelas), compostas por tuplas (linhas) e
atributos (colunas). Cada tabela possui uma chave primária (PK) que identifica unicamente
cada registro, enquanto os relacionamentos entre diferentes entidades são materializados por
meio de chaves estrangeiras (FK). A integridade referencial garante que nenhuma chave
estrangeira aponte para um registro inexistente na tabela referenciada, impedindo
inconsistências órfãs durante operações de inserção, atualização ou exclusão.
3.2 Normalização e Cardinalidades
       A normalização de bancos de dados tem como finalidade eliminar redundâncias
desnecessárias e evitar anomalias de inserção, alteração e remoção. Ao separar os dados
cadastrais do paciente, os registros de triagem, os atendimentos clínicos, o corpo médico e as
especialidades em cinco tabelas distintas, o projeto MedFlow atende às formas normais
essenciais: os dados cadastrais de um médico são armazenados uma única vez na tabela
medico, sendo apenas referenciados nos atendimentos que ele realiza. As cardinalidades
definem quantas ocorrências de uma entidade podem se associar a ocorrências de outra
entidade, orientando o posicionamento correto das chaves estrangeiras no projeto lógico.
3.3 Linguagem SQL (DDL, DML e DQL)
       A Structured Query Language (SQL) é a linguagem padrão para interação com
SGBDs relacionais e divide-se em subconjuntos especializados. A DDL (Data Definition
Language) compreende comandos como CREATE DATABASE, CREATE TABLE e ALTER
TABLE, responsáveis por definir a estrutura física e as restrições do banco. A DML (Data
Manipulation Language) reúne instruções como INSERT, UPDATE e DELETE, empregadas
na persistência e manutenção dos registros operacionais. Por fim, a DQL (Data Query
Language) utiliza a cláusula SELECT combinada a operadores como INNER JOIN, WHERE
e ORDER BY para extrair relatórios consolidados em tempo real.

UNIFACS – Ciência da Computação | MedFlow                                            Page 3 of 13
<PARSED TEXT FOR PAGE: 4 / 13>
3.4 Virtualização de Servidores e Arquitetura Cliente-Servidor
       Em ambientes profissionais de produção, o servidor de banco de dados raramente
executa diretamente na mesma estação de trabalho utilizada pelo usuário final. A virtualização
por meio de hipervisores como o Oracle VM VirtualBox permite emular um servidor
dedicado rodando um sistema operacional orientado a serviços, como o Ubuntu Server LTS.
Nesse arranjo, o SGBD escuta requisições TCP/IP em uma porta específica (padrão 3306 no
MySQL), enquanto o cliente estabelece conexões autenticadas pela rede para submeter
transações SQL.
4 ESTUDO DE CASO E CENÁRIOS DE APLICAÇÃO CLÍNICA
       Para orientar a modelagem do banco de dados e validar o comportamento do sistema
sob diferentes demandas operacionais de uma clínica médica, a equipe mapeou cinco cenários
reais de fluxo assistencial que ocorrem diariamente na recepção, na sala de triagem e nos
consultórios, conforme sintetizado na Tabela 1.
Tabela 1 – Cenários operacionais do fluxo assistencial mapeados no sistema MedFlow
 Cenário Operacional         Fluxo no Banco de Dados (MedFlow) Impacto na Gestão Clínica
 Caso 1 – Admissão e         Inserção de novo registro na tabela      Centraliza o histórico cadastral único
 Primeiro Cadastro           paciente com validação de unicidade do paciente desde a primeira visita à
                             no campo cpf (UNIQUE), evitando          clínica.
                             cadastros duplicados na base.
 Caso 2 – Classificação Registro de pressão arterial, temperatura, Permite priorizar casos críticos
 de Risco na Triagem         sintomas e nível de urgência na tabela   (Vermelho/Laranja/Amarelo) no
                             triagem vinculado ao id_paciente painel em tempo real.
                             (relação 1:N).
 Caso 3 –                    Criação automática do registro em        Assegura rastreabilidade direta entre
 Encaminhamento ao           atendimento ligado de forma              os sinais vitais coletados e a conduta
 Consultório                 exclusiva ao id_triagem (relação         médica.
                             1:1) e ao id_medico responsável.
 Caso 4 – Reincidência e Reutilização do id_paciente já               Elimina redundância de dados e
 Retorno do Paciente         existente para gerar novas triagens e    preserva o histórico longitudinal de
                             novos atendimentos sem duplicar          consultas.
                             endereço, telefone ou CPF.
 Caso 5 – Gestão por         Associação entre especialidade e Organiza a escala clínica e facilita
 Especialidade Médica medico (1:N), permitindo filtrar e              consultas gerenciais por área de
                             distribuir demandas entre Clínica Geral, atuação.
                             Cardiologia e Ortopedia.
Fonte: Elaborado pelos autores (2026).


UNIFACS – Ciência da Computação | MedFlow                                                          Page 4 of 13
<PARSED TEXT FOR PAGE: 5 / 13>
5 ANÁLISE GERAL DOS IMPACTOS E SEGURANÇA DE DADOS
        A adoção de um sistema relacional estruturado como o MedFlow em substituição a
controles manuais traz benefícios operacionais significativos para unidades de saúde, mas
também exige atenção rigorosa a aspectos de segurança, privacidade e disponibilidade da
infraestrutura.
5.1 Pontos Positivos e Ganhos Operacionais
       Integridade e Consistência dos Dados: O uso de chaves primárias e estrangeiras
       impede o registro de atendimentos sem paciente ou sem médico associado, eliminando
       falhas humanas de preenchimento;
       Agilidade na Priorização Clínica: A visualização consolidada em tempo real por
       nível de urgência reduz o tempo de espera de pacientes com quadros agudos;
       Eliminação de Redundância: A normalização em cinco tabelas garante que
       alterações cadastrais (como mudança de telefone de um paciente) reflitam
       instantaneamente em todas as consultas futuras;
       Auditabilidade e Rastreabilidade: Cada registro possui identificadores sequenciais
       (AUTO_INCREMENT) e carimbos de data e hora que permitem rastrear todo o
       percurso do atendimento.
5.2 Desafios Técnicos e Cuidados de Segurança
       Proteção de Dados Sensíveis (LGPD): Registros médicos, diagnósticos e CPFs são
       dados pessoais sensíveis que demandam controle de acesso por usuário autenticado no
       MySQL e restrição de privilégios;
       Disponibilidade do Servidor Virtualizado: Como a aplicação depende da
       comunicação ativa com o servidor MySQL na VM Linux, falhas de rede ou
       desligamento incorreto da máquina virtual interrompem a persistência;
       Tratamento de Exclusões em Cascata: Operações DELETE exigem respeito rigoroso
       à hierarquia de chaves estrangeiras (excluindo primeiro o registro filho em
       atendimento antes da triagem correspondente) para evitar bloqueios por
       violação de integridade.
6 ENGENHARIA DO SISTEMA DESENVOLVIDO
       A construção do MedFlow foi executada em quatro etapas técnicas sequenciais,
integrando infraestrutura de servidores, modelagem de dados, programação SQL e
desenvolvimento da camada de interface.

UNIFACS – Ciência da Computação | MedFlow                                        Page 5 of 13
<PARSED TEXT FOR PAGE: 6 / 13>
6.1 Provisionamento do Servidor Linux e Rede (VirtualBox)
        Inicialmente, foi criada uma máquina virtual dedicada no Oracle VM VirtualBox
com instalação limpa do sistema operacional Ubuntu Server 26.04.1 LTS (sem interface
gráfica, otimizado para consumo reduzido de memória e execução de serviços em segundo
plano). Após a instalação do sistema, procedeu-se à atualização dos repositórios (apt
update e apt upgrade) e à instalação do pacote mysql-server.

        Para permitir que o sistema hospedeiro Windows acessasse o banco de dados dentro da
máquina virtual sem conflitar com serviços locais da porta padrão 3306, configurou-se a
interface de rede da VM em modo Bridge e regra de encaminhamento de portas mapeando a
porta 3307 do host (127.0.0.1:3307) diretamente para a porta 3306 da VM Ubuntu.
Além disso, ajustou-se o arquivo de configuração do MySQL (mysqld.cnf) definindo
bind-address = 0.0.0.0 e criou-se um usuário administrativo dedicado com
privilégios remotos (GRANT ALL PRIVILEGES) para aceitar conexões externas da
aplicação Python e do MySQL Workbench.
6.2 Modelagem Conceitual, Lógica e Cardinalidades
       Com o servidor ativo, projetou-se o modelo de dados relacional do MedFlow
composto por cinco entidades interdependentes, estruturadas para refletir com fidelidade o
fluxo assistencial da clínica, conforme detalhado na Tabela 2.
Tabela 2 – Mapeamento de cardinalidades e regras de negócio do banco de dados MedFlow
 Relacionamento                  Cardinalidade Justificativa Técnica e Regra de Negócio
 Paciente → Triagem              1:N           Um paciente pode passar por várias triagens em datas
                                               distintas; cada registro de triagem pertence a exatamente
                                               um paciente (FK id_paciente em triagem).
 Triagem → Atendimento 1 : 1                   Cada triagem gera um único atendimento médico
                                               vinculado, garantindo unicidade por meio de restrição
                                               UNIQUE na chave estrangeira id_triagem em
                                               atendimento.
 Especialidade → Médico 1 : N                  Uma especialidade médica abrange múltiplos profissionais
                                               cadastrados, enquanto cada médico é vinculado à sua
                                               especialidade principal (FK id_especialidade em
                                               medico).
 Médico → Atendimento            1:N           Um médico realiza diversos atendimentos ao longo de sua
                                               escala, e cada atendimento é conduzido por um único
                                               médico responsável (FK id_medico em
                                               atendimento).
Fonte: Elaborado pelos autores (2026).
UNIFACS – Ciência da Computação | MedFlow                                                       Page 6 of 13
<PARSED TEXT FOR PAGE: 7 / 13>
6.3 Implementação Física SQL (DDL, DML e DQL)
        A criação das tabelas foi executada respeitando a ordem de dependência referencial:
primeiro as entidades independentes (paciente e especialidade), seguidas pelas
entidades dependentes (medico, triagem e atendimento). A seguir apresenta-se a
estrutura DDL utilizada na implantação do banco:




UNIFACS – Ciência da Computação | MedFlow                                         Page 7 of 13
<PARSED TEXT FOR PAGE: 8 / 13>
  CREATE DATABASE IF NOT EXISTS medflow_db CHARACTER SET utf8mb4 COLLATE
  utf8mb4_unicode_ci;
  USE medflow_db;

  CREATE TABLE paciente (
      id_paciente INT AUTO_INCREMENT PRIMARY KEY,
      nome VARCHAR(120) NOT NULL,
      cpf VARCHAR(14) NOT NULL UNIQUE,
      data_nascimento DATE NOT NULL,
      telefone VARCHAR(20),
      endereco VARCHAR(200)
  );

  CREATE TABLE especialidade (
      id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
      nome_especialidade VARCHAR(80) NOT NULL UNIQUE,
      descricao VARCHAR(200)
  );

  CREATE TABLE medico (
      id_medico INT AUTO_INCREMENT PRIMARY KEY,
      nome_medico VARCHAR(120) NOT NULL,
      crm VARCHAR(20) NOT NULL UNIQUE,
      id_especialidade INT NOT NULL,
      CONSTRAINT fk_medico_especialidade FOREIGN KEY (id_especialidade)
          REFERENCES especialidade(id_especialidade)
  );

  CREATE TABLE triagem (
      id_triagem INT AUTO_INCREMENT PRIMARY KEY,
      id_paciente INT NOT NULL,
      nivel_urgencia VARCHAR(20) NOT NULL,
      pressao_arterial VARCHAR(20),
      temperatura DECIMAL(4,1),
      sintomas TEXT NOT NULL,
      data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
      CONSTRAINT fk_triagem_paciente FOREIGN KEY (id_paciente)
          REFERENCES paciente(id_paciente)
  );

  CREATE TABLE atendimento (
      id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
      id_triagem INT NOT NULL UNIQUE,
      id_medico INT NOT NULL,
      diagnostico TEXT,
      status_atendimento VARCHAR(30) DEFAULT 'Em Atendimento',
      data_atendimento DATETIME DEFAULT CURRENT_TIMESTAMP,
      CONSTRAINT fk_atendimento_triagem FOREIGN KEY (id_triagem)
          REFERENCES triagem(id_triagem),
      CONSTRAINT fk_atendimento_medico FOREIGN KEY (id_medico)
          REFERENCES medico(id_medico)
  );



UNIFACS – Ciência da Computação | MedFlow                                  Page 8 of 13
<PARSED TEXT FOR PAGE: 9 / 13>
       Após a criação física, realizou-se a carga inicial de dados (DML) povoando
especialidades médicas (Clínica Geral, Cardiologia de Emergência, Ortopedia e
Traumatologia), profissionais com CRM, pacientes e registros históricos de triagem e
atendimento para testes de consulta. Para alimentar o painel principal da aplicação em tempo
real (DQL), implementou-se uma consulta relacional unindo as cinco tabelas por meio de
cláusulas INNER JOIN:
  SELECT a.id_atendimento AS 'ID Atendimento',
         p.nome AS 'Paciente',
         p.cpf AS 'CPF',
         t.nivel_urgencia AS 'Urgência',
         t.pressao_arterial AS 'Pressão',
         t.temperatura AS 'Temp (°C)',
         m.nome_medico AS 'Médico Responsável',
         e.nome_especialidade AS 'Especialidade',
         a.diagnostico AS 'Diagnóstico'
  FROM atendimento a
  INNER JOIN triagem t ON a.id_triagem = t.id_triagem
  INNER JOIN paciente p ON t.id_paciente = p.id_paciente
  INNER JOIN medico m ON a.id_medico = m.id_medico
  INNER JOIN especialidade e ON m.id_especialidade = e.id_especialidade
  ORDER BY a.id_atendimento DESC;


6.4 Desenvolvimento da Interface Web (Python + Streamlit)
        Para disponibilizar uma interface amigável aos operadores da clínica e demonstrar o
funcionamento prático do banco de dados, desenvolveu-se a aplicação web app.py
utilizando Python, o framework Streamlit, a biblioteca Pandas para manipulação tabular e o
conector oficial mysql-connector-python. A aplicação estabelece conexão TCP/IP
com host="127.0.0.1" e port=3307, exibindo na barra lateral um indicador dinâmico
de status da infraestrutura (Conectado ao MySQL (VM)) e organizando as operações CRUD
em abas funcionais:
        Painel de Emergências e Filtros (READ): Consulta em tempo real com filtragem por
        protocolo de urgência (Todos, Vermelho, Laranja, Amarelo, Verde, Azul) e barra de
        busca instantânea por nome ou CPF do paciente, acompanhada da tabela geral de
        pacientes cadastrados no sistema;
        Novo Paciente (CREATE): Formulário validado que insere novos registros na tabela
        paciente utilizando consultas parametrizadas (prevenção contra SQL Injection) e
        confirmação transacional via conn.commit();



UNIFACS – Ciência da Computação | MedFlow                                          Page 9 of 13
<PARSED TEXT FOR PAGE: 10 / 13>
        Triagem & Atendimento (CREATE Integrado): Fluxo transacional encadeado que
        insere os sinais vitais na tabela triagem, recupera o identificador recém-gerado via
        cursor.lastrowid e cria imediatamente o registro correspondente na tabela
        atendimento associado ao médico escolhido;
        Cancelamento / Exclusão (DELETE): Remoção segura de registros respeitando a
        ordem das chaves estrangeiras (excluindo primeiro a tupla dependente em
        atendimento e, na sequência, o registro pai em triagem).

6.5 Diagrama Entidade-Relacionamento (MySQL Workbench)
       Para documentar visualmente o esquema físico implementado no servidor Linux,
conectou-se o MySQL Workbench à instância da máquina virtual através da porta 3307 e
executou-se a ferramenta de engenharia reversa (Database → Reverse Engineer), gerando o
diagrama EER oficial representado na Figura 1.
    Figura 1 – Diagrama EER do banco de dados MedFlow gerado via engenharia reversa no MySQL
                                           Workbench

           [Inserir aqui a captura de tela do diagrama contendo as 5 tabelas (paciente, triagem,
            atendimento, medico e especialidade) e suas respectivas chaves estrangeiras]


                         Fonte: Elaborado pelos autores no MySQL Workbench (2026).

7 RESULTADOS OBTIDOS, DIFICULDADES E MELHORIAS FUTURAS
7.1 Resultados Obtidos na Validação Prática
        O sistema MedFlow foi submetido a testes de integração e apresentado em
funcionamento ao vivo. Todos os requisitos funcionais foram validados com êxito: o painel
web comunicou-se de forma estável com o banco MySQL hospedado no Ubuntu Server
26.04.1 LTS; novos pacientes cadastrados na interface persistiram imediatamente no disco da
máquina virtual; triagens registradas atualizaram instantaneamente a fila clínica com suas
respectivas especialidades médicas; os filtros por nível de urgência e pesquisa por CPF
responderam sem latência perceptível; e as exclusões respeitaram integralmente as restrições
de integridade referencial, conforme ilustrado na Figura 2.




UNIFACS – Ciência da Computação | MedFlow                                                      Page 10 of 13
<PARSED TEXT FOR PAGE: 11 / 13>
       Figura 2 – Painel operacional web do sistema MedFlow conectado ao servidor MySQL (VM)

   [Inserir aqui a captura de tela da interface em execução mostrando o status verde de conexão com a VM, os
           filtros de urgência, a fila de atendimentos em tempo real e a tabela de pacientes cadastrados]

                                     Fonte: Elaborado pelos autores (2026).

7.2 Dificuldades Encontradas e Soluções Aplicadas
       Conflito de Porta Local (3306): Durante a configuração inicial da comunicação entre
       o host Windows e a máquina virtual Ubuntu, identificou-se conflito na porta padrão
       3306. O problema foi solucionado configurando o redirecionamento de portas no
       VirtualBox para expor o serviço MySQL da VM na porta 3307 do host;
       Permissões de Acesso Remoto no MySQL Linux: Por padrão, o MySQL Server
       instalado no Ubuntu aceita apenas conexões locais via localhost. Foi necessário
       reconfigurar o parâmetro bind-address para 0.0.0.0 e conceder privilégios de
       acesso externo ao usuário da aplicação;
       Ordem de Exclusão em Chaves Estrangeiras (DELETE): Nos testes de
       cancelamento de atendimento, tentativas de excluir diretamente a triagem eram
       bloqueadas pelo SGBD devido à restrição fk_atendimento_triagem. Ajustou-
       se a rotina Python para executar a exclusão em duas etapas ordenadas dentro da
       mesma transação (primeiro atendimento, depois triagem);
       Padronização da Identidade do Sistema: Durante a revisão do projeto, a
       nomenclatura inicial provisória foi substituída de forma padronizada por MedFlow
       tanto na interface quanto na documentação, alinhando a identidade visual do software
       ao domínio de clínica médica.
7.3 Melhorias Futuras
      Autenticação e Perfis de Acesso (RBAC): Implementar tela de login diferenciando
      permissões de recepcionistas, enfermeiros de triagem e médicos;
      Prontuário Eletrônico Completo e Prescrição: Expandir o modelo relacional com
      entidades para histórico de alergias, exames solicitados e emissão de receituário em
      PDF;
      Ordenação Automática por Gravidade (Protocolo de Manchester): Configurar
      ordenação SQL ponderada por peso clínico para manter casos Vermelho e Laranja
      sempre no topo da fila independentemente da ordem de chegada.


UNIFACS – Ciência da Computação | MedFlow                                                          Page 11 of 13
<PARSED TEXT FOR PAGE: 12 / 13>
7.4 Aprendizados Adquiridos
        A execução completa deste projeto proporcionou à equipe uma visão prática e
integrada de engenharia de software e administração de dados. Além de consolidar a escrita de
scripts DDL, DML e consultas relacionais com múltiplos JOINs, o grupo adquiriu
experiência real na configuração de servidores Linux em ambiente virtualizado, diagnóstico
de conectividade de rede, resolução de conflitos de portas, uso de engenharia reversa no
MySQL Workbench e integração entre bancos de dados relacionais e aplicações web
modernas.
8 CONCLUSÃO
        O desenvolvimento do sistema MedFlow atingiu plenamente todos os objetivos
propostos para a disciplina de Sistemas de Banco de Dados. A partir de um problema real do
cotidiano de clínicas médicas e unidades de pronto-atendimento, foi possível construir uma
arquitetura robusta, normalizada e funcional, unindo a solidez transacional do SGBD MySQL
rodando em servidor Linux Ubuntu Server à agilidade de uma interface web interativa em
Python.
        Ficou evidenciado ao longo de todo o desenvolvimento que uma modelagem
conceitual bem fundamentada — com definição precisa de entidades, chaves primárias,
chaves estrangeiras e cardinalidades — é o fator determinante para evitar redundâncias,
garantir a integridade dos dados clínicos e simplificar a construção de consultas analíticas e
operacionais confiáveis.
9 REFERÊNCIAS
CANONICAL LTD. Ubuntu Server 26.04 LTS Documentation: Databases and Networking.
Londres: Canonical, 2026. Disponível em: https://ubuntu.com/server/docs. Acesso em: 1 dez. 2026.
ELMASRI, Ramez; NAVATHE, Shamkant B. Sistemas de Banco de Dados. 7. ed. São Paulo:
Pearson Education do Brasil, 2019.
ORACLE CORPORATION. MySQL 8.0 Reference Manual & MySQL Workbench
Documentation. Redwood Shores: Oracle, 2026. Disponível em: https://dev.mysql.com/doc/. Acesso
em: 1 dez. 2026.
SILBERSCHATZ, Abraham; KORTH, Henry F.; SUDARSHAN, S. Sistema de Banco de Dados. 7.
ed. Rio de Janeiro: GEN LTC, 2020.
STREAMLIT INC. Streamlit Documentation: Connect Streamlit to MySQL. San Francisco:
Streamlit, 2026. Disponível em: https://docs.streamlit.io/. Acesso em: 1 dez. 2026.

UNIFACS – Ciência da Computação | MedFlow                                                Page 12 of 13
<PARSED TEXT FOR PAGE: 13 / 13>
10 ANEXOS
       Os artefatos técnicos produzidos e utilizados durante a construção e apresentação do
projeto MedFlow encontram-se organizados nos seguintes itens complementares:
        ANEXO A – Script SQL Completo (banco_medflow.sql): Arquivo contendo
        toda a estrutura DDL de criação do banco e das cinco tabelas, restrições de integridade
        e massa de dados inicial (DML);
        ANEXO B – Modelo Físico do MySQL Workbench (modelo_medflow.mwb):
        Arquivo editável gerado via engenharia reversa conectado à instância MySQL da VM
        na porta 3307;
        ANEXO C – Código-Fonte da Aplicação Web (app.py): Implementação completa
        da interface em Python/Streamlit responsável pela comunicação cliente-servidor e
        execução das operações CRUD;
        ANEXO D – Apresentação Executiva do Projeto: Conjunto de slides utilizados na
        demonstração ao vivo do sistema MedFlow em sala de aula.




UNIFACS – Ciência da Computação | MedFlow                                            Page 13 of 13