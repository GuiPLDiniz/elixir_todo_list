defmodule ElixirTodoListWeb.TodoLive do
  use ElixirTodoListWeb, :live_view

  alias ElixirTodoList.Repo
  alias ElixirTodoList.Task

  @impl true
  def mount(_params, _session, socket) do
    tasks = Repo.all(Task)
    changeset = Task.changeset(%Task{}, %{})
    form = to_form(changeset)

    socket =
      assign(socket,
        tasks: tasks,
        form: form
      )

    {:ok, socket}
  end

  @impl true
  def handle_event("validate", %{"task" => task_params}, socket) do
    changeset =
      %Task{}
      |> Task.changeset(task_params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, form: to_form(changeset))}
  end

  @impl true
  def handle_event("save_task", %{"task" => task_params}, socket) do
    changeset = Task.changeset(%Task{}, task_params)

    socket_atualizado =
      case Repo.insert(changeset) do
        {:ok, _new_task} ->
          novo_changeset_vazio = Task.changeset(%Task{}, %{})

          socket
          |> assign(:tasks, Repo.all(Task))
          |> assign(:form, to_form(novo_changeset_vazio))
          |> put_flash(:info, "Tarefa salva com sucesso!")

        {:error, failed_changeset} ->
          assign(socket, form: to_form(failed_changeset))
      end

    {:noreply, socket_atualizado}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    task = Repo.get(Task, id)

    if task do
      Repo.delete(task)
    end

    socket =
      socket
      |> assign(:tasks, Repo.all(Task))
      |> put_flash(:info, "Tarefa removida com sucesso!")

    {:noreply, socket}
  end

  @impl true
  def handle_event("toggle_complete", %{"id" => id, "task" => task_params}, socket) do
    task = Repo.get!(Task, id)

    completed_status = task_params["completed"] == "true"

    changeset =
      Task.changeset(task, %{completed: completed_status})

    Repo.update(changeset)

    socket = assign(socket, tasks: Repo.all(Task))

    {:noreply, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="w-full max-w-2xl mx-auto p-4 sm:p-6">
        <div class="card bg-base-100 border border-base-300 shadow-xl">
          <div class="card-body">
            <%!-- CABECALHO --%>
            <div class="text-center mb-4">
              <h1 class="text-3xl font-bold text-base-content">
                Minha Lista de Tarefas
              </h1>

              <p class="text-sm text-base-content/60 mt-2">
                Organize suas atividades e acompanhe seu progresso.
              </p>
            </div>

            <%!-- ESTATISTICAS --%>
            <div class="grid grid-cols-3 gap-2 mb-4">
              <div class="rounded-lg bg-base-200 p-3 text-center">
                <p class="text-xs text-base-content/60">Total</p>
                <p class="text-2xl font-bold text-primary">
                  {length(@tasks)}
                </p>
              </div>

              <div class="rounded-lg bg-base-200 p-3 text-center">
                <p class="text-xs text-base-content/60">Pendentes</p>
                <p class="text-2xl font-bold text-warning">
                  {Enum.count(@tasks, fn task -> not task.completed end)}
                </p>
              </div>

              <div class="rounded-lg bg-base-200 p-3 text-center">
                <p class="text-xs text-base-content/60">Concluidas</p>
                <p class="text-2xl font-bold text-success">
                  {Enum.count(@tasks, fn task -> task.completed end)}
                </p>
              </div>
            </div>

            <%!-- BARRA DE PROGRESSO --%>
            <div class="mb-6">
              <div class="flex justify-between text-sm mb-2">
                <span>Progresso</span>
                <span>
                  {if @tasks == [],
                    do: 0,
                    else:
                      round(
                        Enum.count(@tasks, fn task -> task.completed end) *
                          100 / length(@tasks)
                      )}%
                </span>
              </div>

              <progress
                class="progress progress-success w-full"
                value={Enum.count(@tasks, fn task -> task.completed end)}
                max={max(length(@tasks), 1)}
              >
              </progress>
            </div>

            <%!-- FORMULARIO DE CADASTRO --%>
            <.form
              for={@form}
              id="task-form"
              phx-submit="save_task"
              phx-change="validate"
            >
              <.input
                field={@form[:title]}
                type="text"
                label="Nova Tarefa"
                placeholder="O que precisa ser feito?"
              />

              <.button
                variant="primary"
                phx-disable-with="Salvando..."
                class="btn btn-primary w-full mt-2"
              >
                + Adicionar Tarefa
              </.button>
            </.form>

            <div class="divider">Minhas tarefas</div>

            <%!-- LISTA DE TAREFAS --%>
            <ul id="task-list" class="space-y-3">
              <li
                :for={task <- @tasks}
                id={"task-#{task.id}"}
                class="flex justify-between items-center gap-3 p-4 rounded-lg border border-base-300 bg-base-200"
              >
                <% task_form = Task.changeset(task, %{}) |> to_form(id: "task-#{task.id}") %>

                <.form
                  for={task_form}
                  id={"toggle-form-#{task.id}"}
                  phx-change="toggle_complete"
                  phx-value-id={task.id}
                  class="flex-1 min-w-0"
                >
                  <div class="flex items-center gap-3">
                    <.input
                      type="checkbox"
                      field={task_form[:completed]}
                      class="checkbox checkbox-success flex-shrink-0"
                    />

                    <label
                      for={task_form[:completed].id}
                      class={
                        if task.completed,
                          do: "line-through text-base-content/50 italic break-all cursor-pointer",
                          else: "text-base-content font-medium break-all cursor-pointer"
                      }
                    >
                      {task.title}
                    </label>
                  </div>
                </.form>

                <.button
                  type="button"
                  phx-click="delete"
                  phx-value-id={task.id}
                  class="btn btn-error btn-soft btn-sm btn-circle"
                  aria-label="Excluir tarefa"
                  title="Excluir tarefa"
                >
                  &times;
                </.button>
              </li>
            </ul>

            <%!-- LISTA VAZIA --%>
            <div
              :if={@tasks == []}
              class="text-center py-8 text-base-content/50"
            >
              <p class="text-lg font-medium">
                Nenhuma tarefa cadastrada
              </p>

              <p class="text-sm mt-2">
                Adicione sua primeira tarefa para comecar.
              </p>
            </div>

            <%!-- RODAPE --%>
            <div class="text-center mt-6 text-xs text-base-content/50">
              Desenvolvido com Elixir, Phoenix LiveView e SQLite.
            </div>
          </div>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
