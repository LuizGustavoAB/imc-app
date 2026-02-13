# Pipeline DevOps com Docker

## Objetivo
Demonstrar conhecimentos na cultura DevOps, automação de deploy e utilização de containers Docker. Afim de simular um fluxo simples de  CI/CD.

## Tecnologias Utilizadas
- Docker;
- Node.js;
- Shell Script (sh);
- YAML (Pipeline);
- Express.

## Estrutura dos Arquivos
/
─ Dockerfile
─ deploy.sh
─ pipeline.yml
─ .env
─ app/

## Dockerfile
Responsável por criar a imagem da aplicação.

### Funções principais:
- Definir imagem base (Node 18);
- Copiar aplicação;
- Instalar dependências;
- Expor porta;
- Executar aplicação.

## deploy.sh
Script feito para automatizar o processo de deploy local.

### Etapas do script:
1. Build da imagem Docker;
2. Remoção de container antigo (caso exista);
3. Criação de novo container;
4. Aguardar inicialização;
5. Teste automático via `curl`.

### Execução
É feita ao rodar o comando: sh deploy.sh

## pipeline.yml
Simula uma pipeline de integração contínua (CI/CD) possuindo três estágios:

### 1 - Build
Criação da imagem Docker.

### 2 - Test
- Sobe container temporário;
- Aguarda inicialização;
- Realiza requisição HTTP;
- Remove container.

### 3 - Deploy
- Remove container antigo;
- Sobe nova versão da aplicação.

## Variáveis de Ambiente

Arquivo `.env`:

- PORT=8080

Separa a configuração do código, facilitando a portabilidade e as boas práticas da cultura DevOps.

## Objetivo Acadêmico
Demonstrar Aprendizado em:
- Conceito de CI/CD;
- Dockerização de aplicações;
- Automação de deploy;
- Teste automatizado de disponibilidade;
- Boas práticas DevOps.