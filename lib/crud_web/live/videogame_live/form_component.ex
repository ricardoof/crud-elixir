defmodule CrudWeb.VideogameLive.FormComponent do
  use CrudWeb, :live_component

  alias Crud.Games
  #alias Crud.Games.Videogame

  @impl true
  def update(%{videogame: videogame} = assigns, socket) do
    changeset = Games.Videogame.changeset(videogame, %{})

    {:ok,
    socket
    |> assign(assigns)
    |> assign(:changeset, changeset)
    |> assign(form: to_form(changeset))}
  end

  @impl true
  def handle_event("validate", %{"videogame" => params}, socket) do
    changeset =
      socket.assigns.videogame
      |> Games.Videogame.changeset(params)
      |> Map.put(:action, :validate)

    form = to_form(changeset)
    {:noreply, assign(socket, :form, form)}
  end

  @impl true
  def handle_event("save", %{"videogame" => params}, socket) do
    save_videogame(socket, socket.assigns.action, params)
  end

  # A função que renderiza o HTML do formulário
  # lib/crud_web/live/videogame_live/form_component.ex


@impl true
def render(assigns) do
  ~H"""
  <div class= "flex flex-col items-center justify-center p-6 border rounded-lg">
    <h2 class="text-2xl font-bold"><%= @title %></h2>

    <.form
      for={@form}
      id="videogame-form"
      phx-target={@myself}
      phx-change="validate"
      phx-submit="save"
    >
      <.input field={@form[:nome]} type="text" label="Nome" />
      <.input field={@form[:descricao]} type="textarea" label="Descrição" />
      <.input field={@form[:data_lancamento]} type="date" label="Data de Lançamento" />
      <.input field={@form[:imagem_url]} type="text" label="URL da Imagem" />
      <.input field={@form[:plataformas]} type="text" label="Plataformas" />

      <div class="mt-4">
        <.button phx-disable-with="Salvando...">Salvar</.button>
      </div>
    </.form>
  </div>
  """
end

  # Funções privadas para salvar
  defp save_videogame(socket, :edit, params) do
    case Games.update_videogame(socket.assigns.videogame, params) do
      {:ok, vg} -> send(self(), {:saved, vg}); {:noreply, socket}
      {:error, %Ecto.Changeset{} = changeset} -> {:noreply, assign(socket, changeset: changeset, form: to_form(changeset))}
    end
  end

  defp save_videogame(socket, :new, params) do
    case Games.create_videogame(params) do
      {:ok, vg} -> send(self(), {:saved, vg}); {:noreply, socket}
      {:error, %Ecto.Changeset{} = changeset} -> {:noreply, assign(socket, changeset: changeset, form: to_form(changeset))}
    end
  end
end
