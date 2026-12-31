# Rails Tales

<div>
    <img alt="GitHub commit activity" src="https://img.shields.io/github/commit-activity/t/guilhermevnbraga/railstales">
    <img alt="Último commit" src="https://img.shields.io/github/last-commit/guilhermevnbraga/railstales">
    <img alt="Tamanho do repositório" src="https://img.shields.io/github/repo-size/guilhermevnbraga/railstales">
    <img alt="Github contributors" src="https://img.shields.io/github/contributors/guilhermevnbraga/railstales">
    <img alt="GitHub top language" src="https://img.shields.io/github/languages/top/guilhermevnbraga/railstales">
    <img alt="License" src="https://img.shields.io/github/license/guilhermevnbraga/railstales">
</div>

## Sobre

O **Rails Tales** é um blog desenvolvido em Ruby on Rails onde os usuários publicam textos e comentam nas publicações dos outros.

## Funcionalidades

- **Cadastro de usuários:** registro, login e edição do cadastro.
- **Recuperação de senha:** envio de e-mail com link de redefinição, válido por 2 horas.
- **Postagens:** usuários logados criam, editam e excluem postagens.
- **Comentários:** usuários logados ou não comentam nas postagens, e os comentários de quem não está logado são anônimos.
- **Paginação:** no máximo 3 postagens por página.
- **Internacionalização:** português e inglês, de acordo com o idioma do navegador.

## Tecnologias Utilizadas

- Ruby on Rails 8
- PostgreSQL
- Bootstrap
- Hotwire (Turbo e Stimulus)
- Kaminari
- Sass e PostCSS, via Yarn

## Como Executar o Projeto localmente

### Pré-requisitos

- Ruby 3.3.6
- PostgreSQL
- Node.js e Yarn

### Passos

1. Clone o repositório e instale as dependências:

   ```bash
   git clone https://github.com/guilhermevnbraga/railstales.git
   cd railstales
   bundle install
   yarn install
   ```

2. Crie um arquivo `.env` na raiz do projeto:

   ```bash
   DATABASE_URL=postgres://usuario:senha@localhost:5432/rails_tales_development
   GOOGLE_APP_EMAIL=seu-email
   GOOGLE_APP_PASSWORD=senha-de-app-do-email
   ```

3. Crie e migre o banco de dados:

   ```bash
   rails db:create
   rails db:migrate
   ```

4. Inicie o servidor com o compilador de CSS:

   ```bash
   bin/dev
   ```

5. Acesse http://localhost:3000.
