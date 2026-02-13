# Aplicação para o Cálculo de IMC – JavaScript POO

## Objetivo
Aplicação desenvolvida com o intuito de demonstrar conhecimentos em:

- POO;
- Backend(Node.js);
- Express;
- Integração entre Frontend e Backend;
- Manipulação de JSON;
- Estrutura Full Stack básica.

## Funcionalidade
Aplicação feita para calcular o IMC, sendo informar:

- Peso (kg);
- Altura (cm/m).

E retorna:
- Valor do IMC;
- Classificação detalhada (Abaixo do peso, Normal, Sobrepeso ou Obesidade).

## Tecnologias Utilizadas
- JavaScript
- Node.js
- Express
- HTML
- JSON
- Docker

## Estrutura dos Arquivos
app/
─ imc.js
─ package.json
─ public/
└─ index.htm

## Backend – imc.js
Responsável por:

- Criar o servidor Express;
- Receber requisições POST;
- Realizar cálculo de IMC;
- Retornar resposta no formato JSON;
- Ler porta via variável de ambiente.

## Frontend – index.html
Interface simples onde o usuário:

- Preenche dados (peso e altura);
- Realiza o cálculo;
- Recebe a resposta do servidor.

### Node

- npm install
- npm start

### Docker

- sh deploy.sh

## Conceitos Aplicados
- JavaScript (POO);
- Validação de dados;
- API REST simples;
- Separação de responsabilidades dentro de um projeto;
- Integração cliente/servidor;
- Variáveis de ambiente.

## Objetivo Acadêmico
Demonstar aprendizado no desenvolvimento de aplicações Full Stack. Unindo lógica de programação, backend com o frontend e conceitos de deploy automaziados por script.