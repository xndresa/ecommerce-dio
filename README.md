<h2>Projeto Lógico e Implementação de Banco de Dados para E-commerce</h2>

Este repositório contém o projeto completo de modelagem e implementação de um banco de dados relacional para um cenário de e-commerce. O objetivo foi aplicar os conceitos de modelagem conceitual, lógica e física, com foco em refinamentos de modelos EER (Generalização/Especialização) e na criação de um esquema de banco de dados robusto e funcional.
O projeto inclui a definição de entidades como Cliente (Pessoa Física e Jurídica), Pagamento, Entrega, Fornecedor e Vendedor, além dos relacionamentos entre elas. As definições de chaves primárias e estrangeiras, bem como as constraints (UNIQUE, NOT NULL), foram aplicadas para garantir a integridade dos dados.

<p>Estrutura do Projeto:</p>

 * modelagem_logica.sql: Contém o script DDL (Data Definition Language) para a criação do esquema do banco de dados. Este script define todas as tabelas, seus atributos, chaves e relacionamentos.
 * populacao_dados.sql: Contém o script DML (Data Manipulation Language) para a persistência de dados. Dados de exemplo foram inseridos para permitir a realização de testes e consultas.
 * queries_complexas.sql: Reúne uma série de queries SQL que demonstram a capacidade de manipulação e análise de dados. 
 
 <p>As consultas utilizam cláusulas avançadas como JOIN, GROUP BY, HAVING e ORDER BY para responder a perguntas de negócio, como:</p>

   * Qual a quantidade de pedidos por cliente?
   * Quais produtos estão em estoque e com qual fornecedor?
   * Qual o valor total de pedidos de cada cliente?
Este projeto serve como um portfólio para demonstrar a habilidade em transformar um modelo conceitual em uma solução de banco de dados prática e otimizada, pronta para ser utilizada em um ambiente real.

Como Rodar o Projeto
Para executar este projeto, você precisará de um ambiente com um sistema de gerenciamento de banco de dados (SGBD) compatível com o MySQL.

Siga os passos abaixo para montar o esquema e rodar as queries de exemplo.

Configurar o Ambiente:
Instale o MySQL Server e escolha um cliente para interagir com o banco de dados. Algumas opções recomendadas são:

MySQL Workbench (ferramenta oficial da Oracle)

DBeaver (cliente universal)

HeidiSQL (uma opção leve para Windows)

Executar o Script Único:

Abra seu cliente MySQL e execute o script SQL que você unificou. O script já está em ordem, então ele irá:

Criar o banco de dados ecommerce e todas as tabelas (DDL).

Inserir os dados de teste (DML).

Rodar as consultas de análise e demonstração.

Analisar os Resultados:

Após a execução, você poderá ver os resultados das consultas diretamente no seu cliente, mostrando como os dados foram inseridos e como as informações podem ser extraídas do banco de dados.