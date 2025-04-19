# 🚀 Projeto Teste Prático

## 🌐 Informações sobre o desafio
### Problema
- Nós precisamos suportar vários meios de pagamento para receber de nossos clientes. Eles podem pagar por boleto, por cartão de crédito, por depósito e amanhã podem surgir novas formas como Pix.
- Cada cliente pode escolher como quer fazer o pagamento. Essa escolha deve ficar registrada no sistema e levada em consideração toda vez que um faturamento for gerado para o cliente.
- O faturamento deverá ser executado uma vez por mês no dia de vencimento escolhido pelo cliente e utilizar a forma de pagamento escolhida por ele.

### Requisitos
- CRUD de clientes onde posso selecionar a forma de pagamento de cada cliente. As formas de pagamento devem ser carregadas dinamicamente sem que o CRUD conheça as formas disponíveis.
- O processo de faturamento não pode "conhecer" os métodos de pagamento disponíveis, ele deve tratar todos de forma genérica.
- Esse é o requisito mais importante do projeto: Para adicionar ou remover novas formas de pagamento, não é permitido modificar nenhum código do app, apenas remover ou adicionar novas classes.
- O processo de faturamento deverá faturar diariamente os clientes com vencimento no dia. Para este exemplo basta gerar um log ou algum relatório informando quais clientes foram faturados e qual a forma de pagamento de cada um.
- O processo de faturamento deverá ter garantias de que o mesmo cliente não será faturado mais de uma vez dentro do mesmo mês e em caso de erros (sistema de pagamento indisponível por exemplo), deverá logar o erro ou gerar um relatório e fazer novas tentativas automaticamente.

### Como e o que codificar
- Utilize apenas este repositório para todo o desenvolvimento e entrega do projeto.
- Faça os commits diretamente na branch `main` ou envie Pull Requests e faça o merge nessa branch se preferir.
- Entregue um app funcionando e com testes (RSpec ou Minitest)
- Utilize SQLite para o banco de dados e migrations/schema do Rails para a estrutura.
- Implemente o projeto usando todas as melhores práticas que você conhecer. TDD, CI, etc.
- Diagramas são opcionais, mas se fizer algum, entregue pois temos interesse.
- Nenhum tipo de integração verdadeira é necessário. Quando as classes de pagamento forem chamadas, você pode apenas registrar uma mensagem no console, por exemplo: "Boleto emitido" ou "Cartão debitado".

### O que será avaliado?
- Testes automatizados
  - Iremos executar os testes localmente, tenha certeza que eles estão passando antes de entregar o projeto.
  - Se o projeto não tiver testes ou estiverem em branco ou falhando, não avaliaremos os demais requisitos.
- Simplicidade, clareza e estilo do código
- Arquitetura do código
- Facilidade de plugar novas formas de pagamento
- UI e UX do aplicativo de exemplo
  - Iremos executar o app localmente e verificar se ele funciona como deveria e se é intuitivo.

Não é necessário utilizar um framework para o front-end e nem criar cadastro e autenticação de usuários, consideraremos como bônus se fizer autenticação e/ou fizer um layout responsivo usando Bootstrap.

## 🛠 Requisitos

Antes de começar, certifique-se de ter os seguintes requisitos instalados:

- [Git](https://git-scm.com/)
- [Ruby 3.2.O](https://www.ruby-lang.org/pt/downloads/)
- [Node.js](https://nodejs.org/)

Outras configurações
- [PostgreSQL](https://www.postgresql.org/)
- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/)

Agora, clone o repositório:

```bash
# Via SSH
git clone git@github.com:monde-testes/teste-ruby-arly.git

# Via HTTPS
git clone https://github.com/monde-testes/teste-ruby-arly.git
```

---

## ⚙️ Configuração

Acesse o diretório do projeto e siga os passos abaixo:

1️⃣ **Instale as dependências:**
```bash
bundle install

e

npm install ou yarn install
```

2️⃣ **Configure as variáveis de ambiente:**
```bash
cp .env.example .env
```
> **Edite o arquivo `.env` conforme necessário.**

3️⃣ **Execute as setup iniciais:**
```bash
bin/setup

ou

rails db:create db:migrate
```
4️⃣ **Popule o banco de dados com dados fictícios:**
```bash
rails db:seed
```

### 📌 Dados populados
O script cadastra **3 usuários** (1 admin e 2 clientes), já com carteiras e uma transação de exemplo.

- **Usuário 1 (Admin)**
  - `username: admin_demo@admin.com`
  - `senha: 12345678`

### ⛁ Modelo do Banco de Dados
<img src="./erd.png" alt="Modelo Simples" width="300">

6️⃣ **Inicie o servidor:**
```bash
rails server

em outra aba rode

bundle exec sidekiq

```

---

## 🔧 Scripts úteis

### ✅ Executar testes automatizados
```bash
rspec spec
```

### 🛠 Ferramentas Medir a Cobertura de Testes
- **Coverage: Para verificar a cobertura**
  - Acesse a pasta na raiz do projeto chamada `coverage`
  - Abra o arquivo chamado `index.html` em seu navegador

### 📌 Gerar diagrama do banco de dados

  ```bash
  bundle exec erd
  ```
---

## 🐳 Configuração do Docker


### 🚀 **Como rodar o frontend com Docker**

1️⃣ **Subir o container:**
```bash
docker-compose up
```
Isso irá iniciar o sistema na porta **3000**.

2️⃣ **Forçar a reconstrução da imagem:**
```bash
docker-compose up --build
```
Se houver mudanças no código, esta opção garante que o Docker reconstrua a imagem antes de rodar o container.

3️⃣ **Parar a execução dos containers:**
```bash
docker-compose stop
```
Isso pausa os containers sem removê-los.

4️⃣ **Remover os containers e liberar recursos:**
```bash
docker-compose down
```
Essa opção desliga e remove os containers, redes e volumes criados pelo docker-compose up.

OBS: Ajuste as configurações do arquivo `.env`, e caso queira usaro `postgres` mude a configuração do arquivo `config\database.yml`(Deixei um exemplo de como usar)

---
