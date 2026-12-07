defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "exibe a pagina inicial do Todo List", %{conn: conn} do
    {:ok, _view, html} = live(conn, "/")

    assert html =~ "Minha Lista de Tarefas"
  end

  test "exibe as tarefas iniciais", %{conn: conn} do
    {:ok, _view, html} = live(conn, "/")

    assert html =~ "Comprar leite"
    assert html =~ "Aprender LiveView"
  end

  test "adiciona uma nova tarefa", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{title: "Estudar Elixir"})
    |> render_submit()

    assert has_element?(view, "#task-list li", "Estudar Elixir")
  end

  test "nao permite adicionar uma tarefa vazia", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{title: ""})
    |> render_submit()

    assert view
           |> element("#task-list")
           |> render() =~ "Comprar leite"

    refute has_element?(view, "#task-list li:nth-child(3)")
  end

  test "tarefas adicionadas nao persistem em uma nova sessao", %{conn: conn} do
    {:ok, view, _html} = live(conn, "/")

    view
    |> form("#task-form", %{title: "Tarefa temporaria"})
    |> render_submit()

    assert has_element?(view, "#task-list li", "Tarefa temporaria")

    {:ok, _new_view, html} = live(conn, "/")

    refute html =~ "Tarefa temporaria"
  end
end
