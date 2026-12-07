# Repositório para atividades da disciplina INF 321 - UFV

- [Atividade 1 (inclui as Atividades 2 e 3)](https://github.com/pedrot00/web-development-activities/tree/main/Atividade%201)
- [Atividade 4](https://github.com/pedrot00/web-development-activities/tree/main/Atividade%204)
- [Atividade 5](https://github.com/pedrot00/web-development-activities/tree/main/hello)
- [Atividade 6](https://github.com/pedrot00/web-development-activities/tree/main/Atividade%206/rumbl)
- [Atividade 7](https://github.com/pedrot00/web-development-activities/tree/main/Atividade%207/rumbl)

---

## Atividade 1 (inclui as Atividades 2 e 3)

📁 Pasta: `Atividade 1`

As Atividades 2 e 3 não têm pasta própria: elas são *features* da primeira atividade
e estão contidas na pasta `Atividade 1`.

---

## Atividade 4

Aplicação publicada online, então não é necessário rodar nada localmente.

🔗 Para testar, acesse:
[https://hello-phoenix-5mjb.onrender.com/saudacao/en/Pedro](https://hello-phoenix-5mjb.onrender.com/saudacao/en/Pedro)

Você pode substituir `Pedro` pelo nome que desejar e trocar `en` por `pt` para receber a saudação em português.

Exemplos:

- `/saudacao/en/Maria`
- `/saudacao/pt/Joao`

---

## Atividade 5

📁 Pasta: `hello`

---

## Atividade 6

📁 Pasta: `Atividade 6`

---

## Atividade 7

📁 Pasta: `Atividade 7/rumbl`

Projeto **Rumbl** (Phoenix 1.8 + Ecto + PostgreSQL), com o cadastro de usuários da Unidade 4.3:

- validação de formato do `username` (apenas letras, números e underlines);
- edição de usuários (**Edit**);
- remoção de usuários (**Delete**), alterando de fato o banco de dados.

### Pré-requisitos

- Elixir e Phoenix 1.8 instalados
- PostgreSQL instalado e em execução

### Como rodar

1. Entre na pasta do projeto:
   ```
   cd "Atividade 7/rumbl"
   ```
2. Em `config/dev.exs`, coloque o `username` e o `password` do **seu** PostgreSQL local
   (o padrão do Phoenix é `postgres` / `postgres`).
   Se a senha estiver errada, aparece o erro `invalid_password`; corrija o arquivo e reinicie o servidor.
3. Execute:
   ```
   mix deps.get
   mix ecto.create
   mix ecto.migrate
   mix phx.server
   ```
4. Acesse http://localhost:4000/users

### Como testar

- Acesse http://localhost:4000/users/new e crie usuários.
- Um username inválido (ex.: `jose valim`) mostra o erro de formato ao lado do campo.
- Em http://localhost:4000/users use os links **View**, **Edit** e **Delete**.
- No IEx (`iex -S mix`):
  ```
  alias Rumbl.Accounts
  alias Rumbl.Accounts.User
  Accounts.change_user(%User{}, %{name: "Test", username: "user@invalid!"})
  ```
  O changeset deve retornar `valid?: false` com o erro de formato em `username`.

### Arquivos principais

- `lib/rumbl/accounts/user.ex`: schema e changeset (validações)
- `lib/rumbl/accounts.ex`: contexto `Rumbl.Accounts` (CRUD)
- `lib/rumbl_web/router.ex`: rotas `resources "/users"`
- `lib/rumbl_web/controllers/user_controller.ex`: ações do controller
- `lib/rumbl_web/controllers/user_html/`: templates `.heex`
