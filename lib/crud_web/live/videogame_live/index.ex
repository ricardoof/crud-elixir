defmodule CrudWeb.VideogameLive.Index do
  use CrudWeb, :live_view

  alias Crud.Games

  @impl true
  def mount(_params, _session, socket) do
    videogames = Games.list_videogames()
    {:ok,
     socket
     |> stream(:videogames, videogames)
     |> assign(:show_form, false)
     |> assign(:videogame, nil)}
  end

  @impl true
  def handle_event("new_game", _, socket) do
    {:noreply,
     socket
     |> assign(:show_form, true)
     |> assign(:videogame, %Crud.Games.Videogame{})
     |> assign(:action, :new)}
  end

  @impl true
  def handle_event("edit_game", %{"id" => id}, socket) do
    {:noreply,
     socket
     |> assign(:show_form, true)
     |> assign(:videogame, Games.get_videogame!(id))
     |> assign(:action, :edit)}
  end

  @impl true
  def handle_info({:saved, _videogame}, socket) do
    videogames = Games.list_videogames()
    {:noreply,
     socket
     |> assign(:show_form, false)
     |> stream(:videogames, videogames, reset: true)}
  end

  @impl true
  def handle_event("delete_game", %{"id" => id}, socket) do
    videogame = Games.get_videogame!(id)
    {:ok, _} = Games.delete_videogame(videogame)

    {:noreply, stream_delete(socket, :videogames, videogame)}
  end

  # lib/crud_web/live/videogame_live/index.ex

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="flex flex-col items-center justify-center p-6">
        <h1 class="text-3xl font-bold">Meus Videogames</h1>
        <div class="p-4">
          <.button phx-click="new_game" id="new-game-btn">
            Adicionar Novo Videogame
          </.button>
        </div>

        <%= if @show_form do %>
          <.live_component
            module={CrudWeb.VideogameLive.FormComponent}
            id="videogame-form-component"
            title={if(@action == :new, do: "Novo Videogame", else: "Editar Videogame")}
            action={@action}
            videogame={@videogame}
          />
        <% end %>

        <table class="mt-4 w-full text-left">
          <thead>
            <tr>
              <th class="p-2 border-b">Nome</th>
              <th class="p-2 border-b">Plataformas</th>
              <th class="p-2 border-b">Ações</th>
            </tr>
          </thead>
          <tbody id="videogames" phx-update="stream">
            <%= for {id, game} <- @streams.videogames do %>
              <tr id={id}>
                <td class="p-2 border-b">{game.nome}</td>
                <td class="p-2 border-b">{game.plataformas}</td>
                <td class="p-2 border-b space-x-2">
                  <.link href={~p"/videogames/#{game.id}"}>Ver</.link>
                  <.button phx-click="edit_game" phx-value-id={game.id} id={"edit-game-#{game.id}"}>
                    Editar
                  </.button>
                  <.button
                    type="button"
                    class="bg-red-500 hover:bg-red-600"
                    phx-click="delete_game"
                    phx-value-id={game.id}
                    data-confirm="Tem certeza que quer apagar este jogo?"
                  >
                    Apagar
                  </.button>
                </td>
              </tr>
            <% end %>
          </tbody>
        </table>
      </div>
    </Layouts.app>
    """
  end
end
