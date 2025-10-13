# lib/crud/games/videogame.ex
defmodule Crud.Games.Videogame do
  use Ecto.Schema
  import Ecto.Changeset

  schema "videogames" do
    field :nome, :string
    field :descricao, :string
    field :data_lancamento, :date
    field :imagem_url, :string
    field :plataformas, :string

    timestamps(type: :utc_datetime)
  end

  @spec changeset(
          {map(),
           %{
             optional(atom()) =>
               atom()
               | {:array | :assoc | :embed | :in | :map | :parameterized | :supertype | :try,
                  any()}
           }}
          | %{
              :__struct__ => atom() | %{:__changeset__ => any(), optional(any()) => any()},
              optional(atom()) => any()
            },
          :invalid | %{optional(:__struct__) => none(), optional(atom() | binary()) => any()}
        ) :: Ecto.Changeset.t()
  @doc """
  Um changeset para criar/atualizar um videogame.
  """
  def changeset(videogame, attrs) do
    videogame
    |> cast(attrs, [:nome, :descricao, :data_lancamento, :imagem_url, :plataformas])
    |> validate_required([:nome, :plataformas])
  end
end
