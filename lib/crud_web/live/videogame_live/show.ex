# lib/crud_web/live/videogame_live/show.ex
defmodule CrudWeb.VideogameLive.Show do
  use CrudWeb, :live_view

  alias Crud.Games

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    videogame = Games.get_videogame!(id)
    {:ok, assign(socket, :videogame, videogame)}
  end

  @impl true
  @spec render(any()) :: Phoenix.LiveView.Rendered.t()
  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center justify-center p-6">
      <h1 class="text-3xl font-bold gap-4 p-4"><%= @videogame.nome %></h1>

      <div class="flex flex-col w-250 items-center justify-center p-4 border rounded-lg">
        <img src={@videogame.imagem_url} alt={"Capa de " <> @videogame.nome} class="w-1/3 float-left mr-4 mb-4 rounded-md" />
        <p><strong>Plataformas:</strong> <%= @videogame.plataformas %></p>
        <p><strong>Data de Lançamento:</strong> <%= @videogame.data_lancamento %></p>
        <p class="mt-4"><%= @videogame.descricao %></p>
      </div>

      <div class="flex justify-center mt-6">
        <.link href={~p"/videogames"}>
          <.button>Voltar para a lista</.button>
        </.link>
      </div>
    </div>
    """
  end
end
