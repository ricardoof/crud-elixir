defmodule CrudWeb.TarefaLive.Form do
  use CrudWeb, :live_view

  alias Crud.Tarefas
  alias Crud.Tarefas.Tarefa

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage tarefa records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="tarefa-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:titulo]} type="text" label="Titulo" />
        <.input field={@form[:concluida]} type="checkbox" label="Concluida" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Tarefa</.button>
          <.button navigate={return_path(@return_to, @tarefa)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    tarefa = Tarefas.get_tarefa!(id)

    socket
    |> assign(:page_title, "Edit Tarefa")
    |> assign(:tarefa, tarefa)
    |> assign(:form, to_form(Tarefas.change_tarefa(tarefa)))
  end

  defp apply_action(socket, :new, _params) do
    tarefa = %Tarefa{}

    socket
    |> assign(:page_title, "New Tarefa")
    |> assign(:tarefa, tarefa)
    |> assign(:form, to_form(Tarefas.change_tarefa(tarefa)))
  end

  @impl true
  def handle_event("validate", %{"tarefa" => tarefa_params}, socket) do
    changeset = Tarefas.change_tarefa(socket.assigns.tarefa, tarefa_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"tarefa" => tarefa_params}, socket) do
    save_tarefa(socket, socket.assigns.live_action, tarefa_params)
  end

  defp save_tarefa(socket, :edit, tarefa_params) do
    case Tarefas.update_tarefa(socket.assigns.tarefa, tarefa_params) do
      {:ok, tarefa} ->
        {:noreply,
         socket
         |> put_flash(:info, "Tarefa updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, tarefa))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_tarefa(socket, :new, tarefa_params) do
    case Tarefas.create_tarefa(tarefa_params) do
      {:ok, tarefa} ->
        {:noreply,
         socket
         |> put_flash(:info, "Tarefa created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, tarefa))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _tarefa), do: ~p"/tarefas"
  defp return_path("show", tarefa), do: ~p"/tarefas/#{tarefa}"
end
