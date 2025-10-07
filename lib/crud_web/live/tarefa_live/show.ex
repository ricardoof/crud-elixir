defmodule CrudWeb.TarefaLive.Show do
  use CrudWeb, :live_view

  alias Crud.Tarefas

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Tarefa {@tarefa.id}
        <:subtitle>This is a tarefa record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/tarefas"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/tarefas/#{@tarefa}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit tarefa
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Titulo">{@tarefa.titulo}</:item>
        <:item title="Concluida">{@tarefa.concluida}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Tarefa")
     |> assign(:tarefa, Tarefas.get_tarefa!(id))}
  end
end
