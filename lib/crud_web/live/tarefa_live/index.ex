defmodule CrudWeb.TarefaLive.Index do
  use CrudWeb, :live_view

  alias Crud.Tarefas

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Tarefas
        <:actions>
          <.button variant="primary" navigate={~p"/tarefas/new"}>
            <.icon name="hero-plus" /> New Tarefa
          </.button>
        </:actions>
      </.header>

      <.table
        id="tarefas"
        rows={@streams.tarefas}
        row_click={fn {_id, tarefa} -> JS.navigate(~p"/tarefas/#{tarefa}") end}
      >
        <:col :let={{_id, tarefa}} label="Titulo">{tarefa.titulo}</:col>
        <:col :let={{_id, tarefa}} label="Concluida">{tarefa.concluida}</:col>
        <:action :let={{_id, tarefa}}>
          <div class="sr-only">
            <.link navigate={~p"/tarefas/#{tarefa}"}>Show</.link>
          </div>
          <.link navigate={~p"/tarefas/#{tarefa}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, tarefa}}>
          <.link
            phx-click={JS.push("delete", value: %{id: tarefa.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Tarefas")
     |> stream(:tarefas, list_tarefas())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    tarefa = Tarefas.get_tarefa!(id)
    {:ok, _} = Tarefas.delete_tarefa(tarefa)

    {:noreply, stream_delete(socket, :tarefas, tarefa)}
  end

  defp list_tarefas() do
    Tarefas.list_tarefas()
  end
end
