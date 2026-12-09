
# Todo List — Elixir + Phoenix LiveView

## Identificação

- **Aluno:** Guilherme Pessôa Lima Diniz
- **Matrícula:** 20260001310
- **Curso:** Engenharia da Computação
- **Instituição:** Universidade Federal do Maranhão (UFMA)
- **Disciplina:** Programação Funcional
- **Atividade:** Trabalho da Unidade 3

## Vídeo de apresentação

[Assistir à demonstração e apresentação do projeto](https://drive.google.com/drive/folders/1GKlaQnPBHMoswL1Rrmpk5Z4ix92CXOFi?usp=sharing)

## Repositório

https://github.com/GuiPLDiniz/elixir_todo_list

## Tutorial original

[Como Criar um App Todo List com Elixir e LiveView do Zero](https://lambdageo-edu.github.io/lambdageo-tutorials/elixir/)

## Descrição

Aplicação web de gerenciamento de tarefas desenvolvida
incrementalmente com Elixir e Phoenix LiveView, utilizando
conceitos de programação funcional, persistência de dados
e interfaces reativas.

O estado da aplicação é mantido no servidor, enquanto
a interface é atualizada em tempo real por meio de
WebSocket, sem a necessidade de implementar JavaScript
manualmente.

Os dados são armazenados em um banco SQLite, permitindo
a persistência das tarefas mesmo após o encerramento
e a reinicialização do servidor.

## Funcionalidades

- Cadastro de novas tarefas.
- Listagem das tarefas cadastradas.
- Validação de títulos obrigatórios.
- Validação reativa durante a digitação.
- Limpeza automática do formulário após o cadastro.
- Marcação e desmarcação de tarefas como concluídas.
- Exclusão permanente de tarefas.
- Persistência dos dados em SQLite.
- Atualização da interface em tempo real.
- Mensagens de confirmação das operações.
- Contadores de tarefas totais, pendentes e concluídas.
- Barra de progresso de conclusão.
- Interface responsiva.
- Compatibilidade com temas claro e escuro.
- Testes automatizados com banco de dados independente.

## Tecnologias utilizadas

| Tecnologia | Versão utilizada |
| --- | --- |
| Erlang/OTP | 29.1 |
| Elixir | 1.20.5 |
| Phoenix | 1.8.17 |
| Phoenix LiveView | 1.1.34 |
| Ecto | 3.15.0 |
| Ecto SQLite3 | 0.27.0 |
| SQLite | Banco de dados |
| Tailwind CSS | 4.1.12 |
| daisyUI | 5.0.35 |
| Git | 2.51.2 |

## Pré-requisitos

- Erlang/OTP e Elixir compatíveis com as dependências.
- Git.
- Acesso à internet para instalação das dependências.

Recomenda-se utilizar as versões de Erlang e Elixir
informadas na seção de tecnologias utilizadas.

## Como executar

Clone o repositório:

```bash
git clone https://github.com/GuiPLDiniz/elixir_todo_list.git
cd elixir_todo_list
```

Instale o Hex e o Rebar, caso ainda não estejam instalados:

```bash
mix local.hex --force
mix local.rebar --force
```

Instale as dependências e prepare os assets:

```bash
mix setup
```

Crie o banco de dados e execute as migrations:

```bash
mix ecto.create
mix ecto.migrate
```

Inicie o servidor:

```bash
mix phx.server
```

Acesse a aplicação:

http://localhost:4000

Para encerrar o servidor, utilize Ctrl+C.

## Testes automatizados

O projeto utiliza ExUnit, Phoenix.LiveViewTest e
Ecto SQL Sandbox.

Os testes são executados em um banco SQLite independente
do banco utilizado durante o desenvolvimento.

### Preparação do banco de testes no Linux ou macOS

```bash
MIX_ENV=test mix ecto.create
MIX_ENV=test mix ecto.migrate
mix test
```

### Preparação do banco de testes no Windows PowerShell

```powershell
$env:MIX_ENV = "test"
mix ecto.create
mix ecto.migrate
Remove-Item Env:MIX_ENV
mix test
```

Os testes verificam:

- Renderização da página inicial.
- Listagem das tarefas armazenadas.
- Cadastro de novas tarefas.
- Validação de títulos vazios.
- Persistência entre sessões.
- Mensagens de sucesso.
- Exclusão de tarefas.
- Marcação de tarefas como concluídas.
- Desmarcação de tarefas concluídas.
- Persistência do estado de conclusão.

## Estrutura principal

| Arquivo | Responsabilidade |
| --- | --- |
| `lib/elixir_todo_list_web/live/todo_live.ex` | Estado, eventos e interface LiveView |
| `lib/elixir_todo_list/task.ex` | Schema Task e validação por changeset |
| `lib/elixir_todo_list/repo.ex` | Comunicação com o banco de dados |
| `lib/elixir_todo_list/application.ex` | Inicialização dos processos da aplicação |
| `lib/elixir_todo_list_web/router.ex` | Configuração das rotas |
| `priv/repo/migrations/` | Estrutura e migrations do banco |
| `assets/css/app.css` | Configuração visual e temas |
| `config/test.exs` | Configuração do ambiente de testes |
| `test/test_helper.exs` | Inicialização dos testes e Sandbox |
| `test/elixir_todo_list_web/live/todo_live_test.exs` | Testes automatizados do TodoLive |

## Arquitetura

O Phoenix LiveView mantém o estado da interface no
servidor por meio dos assigns associados ao socket.

Os eventos disparados pelo navegador são processados
pelas funções handle_event/3.

O Ecto realiza as operações de persistência e utiliza
changesets para validar e preparar os dados.

Após cada operação, o LiveView atualiza o estado
da aplicação e transmite as alterações da interface
ao navegador.

## Operações CRUD

| Operação | Funcionalidade | Função Ecto |
| --- | --- | --- |
| Create | Cadastrar tarefa | Repo.insert/1 |
| Read | Listar tarefas | Repo.all/1 |
| Update | Alterar conclusão | Repo.update/1 |
| Delete | Excluir tarefa | Repo.delete/1 |

## Conceitos de programação funcional

Durante o desenvolvimento foram utilizados:

- Imutabilidade de dados.
- Pattern matching.
- Funções anônimas.
- Funções de ordem superior.
- Operador pipeline.
- Manipulação funcional de listas.
- Expressões condicionais.
- Gerenciamento de estado por meio de structs e assigns.
- Separação entre transformações de dados e efeitos
  de persistência.

## Dificuldades encontradas

Durante o desenvolvimento, foram identificados e
resolvidos alguns desafios técnicos:

- Configuração do ambiente Elixir e Erlang no Windows.
- Gerenciamento das dependências do Phoenix.
- Transição do armazenamento em memória para SQLite.
- Sincronização do formulário com o estado do LiveView.
- Limpeza automática do formulário após o cadastro.
- Configuração de um banco exclusivo para testes.
- Tratamento de caracteres codificados em HTML nos testes.

A limpeza automática do formulário foi corrigida
com a utilização do evento validate e do atributo
phx-change, sincronizando os dados do formulário
com o estado mantido no servidor.

## Histórico de desenvolvimento

O desenvolvimento foi realizado incrementalmente,
com commits representando as principais etapas:

1. Configuração inicial do projeto e Git.
2. Criação do esqueleto do Phoenix.
3. Implementação inicial do TodoLive.
4. Gerenciamento de tarefas em memória.
5. Configuração do Ecto e SQLite.
6. Integração do LiveView com a persistência.
7. Implementação do CRUD completo e personalização visual.
8. Documentação final.

## Referências

- [Tutorial original](https://lambdageo-edu.github.io/lambdageo-tutorials/elixir/)
- [Elixir](https://elixir-lang.org/)
- [Phoenix Framework](https://www.phoenixframework.org/)
- [Phoenix LiveView](https://hexdocs.pm/phoenix_live_view/)
- [Ecto](https://hexdocs.pm/ecto/)
- [SQLite](https://www.sqlite.org/)
- [Tailwind CSS](https://tailwindcss.com/)
- [daisyUI](https://daisyui.com/)
