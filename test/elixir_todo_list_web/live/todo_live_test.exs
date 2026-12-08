defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  alias ElixirTodoList.Repo
  alias ElixirTodoList.Task

  setup do
    owner =
      Ecto.Adapters.SQL.Sandbox.start_owner!(
        Repo,
        shared: true
      )

    on_exit(fn ->
      Ecto.Adapters.SQL.Sandbox.stop_owner(owner)
    end)

    :ok
  end

  test "exibe a pagina inicial do Todo List", %{conn: conn} do
    {:ok, _view, html} = live(conn, "/")

    assert html =~ "Minha Lista de Tarefas"
  end

  test "exibe as tarefas armazenadas no banco", %{conn: conn} do
    %Task{}
    |> Task.changeset(%{title: "Estudar Elixir"})
    |> Repo.insert!()

    {:ok, _view, html} = live(conn, "/")

    assert html =~ "Estudar Elixir"
  end

  test "adiciona uma nova tarefa", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{task: %{title: "Aprender Ecto"}})
    |> render_submit()

    assert has_element?(view, "#task-list li", "Aprender Ecto")

    assert Repo.get_by(Task, title: "Aprender Ecto")
  end

  test "nao permite adicionar uma tarefa vazia", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    quantidade_anterior = Repo.aggregate(Task, :count)

    view
    |> form("#task-form", %{task: %{title: ""}})
    |> render_submit()

    assert has_element?(view, "#task-form .text-error", "can't be blank")

    assert Repo.aggregate(Task, :count) == quantidade_anterior
  end

  test "tarefas persistem em uma nova sessao", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{task: %{title: "Tarefa persistente"}})
    |> render_submit()

    assert has_element?(view, "#task-list li", "Tarefa persistente")

    {:ok, _new_view, html} = live(conn, "/")

    assert html =~ "Tarefa persistente"
  end

  test "exibe mensagem de sucesso ao cadastrar tarefa", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{task: %{title: "Nova tarefa"}})
    |> render_submit()

    assert render(view) =~ "Tarefa salva com sucesso!"
  end

  test "exclui uma tarefa da interface e do banco", %{conn: conn} do
    task =
      %Task{}
      |> Task.changeset(%{title: "Tarefa para excluir"})
      |> Repo.insert!()

    {:ok, view, _html} = live(conn, "/")

    view
    |> element("#task-#{task.id} button[phx-click='delete']")
    |> render_click()

    refute has_element?(view, "#task-#{task.id}")

    assert Repo.get(Task, task.id) == nil

    assert render(view) =~ "Tarefa removida com sucesso!"
  end

  test "marca uma tarefa como concluida", %{conn: conn} do
    task =
      %Task{}
      |> Task.changeset(%{title: "Tarefa para concluir"})
      |> Repo.insert!()

    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#toggle-form-#{task.id}", %{task: %{completed: "true"}})
    |> render_change()

    assert Repo.get!(Task, task.id).completed == true

    assert has_element?(view, "#task-#{task.id} label.line-through")
  end

  test "desmarca uma tarefa concluida", %{conn: conn} do
    task =
      %Task{}
      |> Task.changeset(%{
        title: "Tarefa concluida",
        completed: true
      })
      |> Repo.insert!()

    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#toggle-form-#{task.id}", %{task: %{completed: "false"}})
    |> render_change()

    assert Repo.get!(Task, task.id).completed == false

    refute has_element?(view, "#task-#{task.id} label.line-through")
  end

  test "mantem o estado de conclusao em uma nova sessao", %{conn: conn} do
    task =
      %Task{}
      |> Task.changeset(%{title: "Conclusao persistente"})
      |> Repo.insert!()

    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#toggle-form-#{task.id}", %{task: %{completed: "true"}})
    |> render_change()

    {:ok, new_view, _html} = live(conn, "/")

    assert Repo.get!(Task, task.id).completed == true

    assert has_element?(new_view, "#task-#{task.id} label.line-through")
  end
end
