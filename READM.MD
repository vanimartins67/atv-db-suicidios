Projeto de Banco de Dados: Dados de Suicídios no Brasil (2010 - 2019)

Este projeto consiste na modelagem física, povoamento e criação de views para um banco de dados relacional, utilizando a série histórica proveniente do Sistema de Informação sobre Mortalidade (SIM) do DATASUS.

O objetivo da atividade é estruturar as informações de registros em um modelo relacional, conectando a tabela fato (Suicidios) às suas respectivas dimensões (Estados, Estado Civil, Escolaridade e Causas), e construir 7 consultas analíticas sobre esses dados.

**Sobre os Dados Utilizados
Para atender ao requisito de volume (entre 50 e 1000 registros) e garantir a estabilidade do script SQL sem a necessidade de anexar arquivos externos pesados, a base foi povoada com 60 registros 100% reais extraídos aleatoriamente do dataset original (CSV).

As categorias de referência (CIDs de causas, escolaridade, estados civis e siglas dos estados) também foram inseridas respeitando rigorosamente o padrão adotado pelo Ministério da Saúde. O povoamento foi feito via comandos INSERT INTO diretos no script, dispensando o uso de assistentes de importação.

**Pré-requisitos
Para executar este projeto, você precisará de:

Um Sistema Gerenciador de Banco de Dados (SGBD) relacional (ex: MySQL, PostgreSQL, Firebird).

Uma ferramenta de administração de banco de dados (ex: MySQL Workbench, DBeaver).

O script SQL fornecido na entrega.

**Passo a Passo para Execução (Como rodar o projeto)
Para garantir que o script rode sem conflitos de tabelas pré-existentes ou chaves duplicadas (Erros 1050 ou 1062), siga esta ordem exata de execução no seu SGBD:

1. Preparação do Ambiente (Clean Slate):
Abra uma nova aba de query e garanta que o ambiente está limpo executando a criação do banco do zero:

SQL
DROP DATABASE IF EXISTS db_suicidios;
CREATE DATABASE db_suicidios;
USE db_suicidios;

2. Execução do Script Principal:
Abra o arquivo .sql fornecido e execute-o por completo. Ele está estruturado de forma sequencial para respeitar a integridade referencial (Foreign Keys):

Parte 1 (DDL): Criação das tabelas dimensionais e da tabela fato.

Parte 2 (DML): Povoamento das tabelas de referência (Estados, Estado_civil, Escolaridade, Causas).

Parte 3 (DML): Povoamento da tabela Suicidios com os 60 registros reais da amostra.

Parte 4 (DDL/DQL): Criação das 7 VIEWS solicitadas no projeto.

**Consultas Elaboradas (Views)
Ao final da execução do script, 7 views estarão disponíveis no banco de dados para consulta rápida. Para visualizá-las, basta executar um SELECT * FROM nome_da_view;.

vw_idade_sexo_estado: Lista a idade, sexo e o estado da ocorrência.

vw_total_por_estado: Exibe a volumetria total de registros agrupada por estado.

vw_top10_estados: Mostra os 10 estados com o maior número de casos registrados na base.

vw_casos_por_escolaridade: Consolida a quantidade de casos de acordo com o nível de escolaridade da vítima.

vw_casos_por_estado_civil: Consolida a quantidade de registros por estado civil.

vw_media_idade_estado: Calcula a média de idade das vítimas, agrupada por estado de ocorrência.

vw_relatorio_casos: Relatório analítico completo cruzando os descritivos de Estado, Estado Civil, Escolaridade, Causa (CID) e a quantidade de ocorrências daquela combinação.

**Entrega
Arquivo principal: Contém o script SQL unificado com todas as tabelas, inserts e views.

Instruções: Basta executar o script completo para gerar e popular o banco de dados.
