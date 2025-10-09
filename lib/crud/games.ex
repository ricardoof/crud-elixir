# lib/crud/games.ex
defmodule Crud.Games do
  @moduledoc """
  O contexto para os Videogames.
  """
  import Ecto.Query, warn: false
  alias Crud.Repo
  alias Crud.Games.Videogame

  @doc """
  Retorna a lista de videogames.
  """
  def list_videogames do
    Repo.all(Videogame)
  end

  # Adicionaremos as funções create, update e delete aqui depois.
  @doc "Busca um videogame pelo ID."
  def get_videogame!(id), do: Repo.get!(Videogame, id)

  @doc "Cria um novo videogame."
  def create_videogame(attrs \\ %{}) do
    %Videogame{}
    |> Videogame.changeset(attrs)
    |> Repo.insert()
  end

  @doc "Atualiza um videogame existente."
  def update_videogame(%Videogame{} = videogame, attrs) do
    videogame
    |> Videogame.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deleta um videogame.
  """
  def delete_videogame(%Videogame{} = videogame) do
    Repo.delete(videogame)
  end
end
