defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "exibe a pagina inicial do Todo List", %{conn: conn} do
    {:ok, _view, html} = live(conn, "/")

    assert html =~ "Meu Todo List (Hello LiveView!)"
  end
end
