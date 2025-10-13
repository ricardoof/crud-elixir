defmodule Crud.Animes.Anime do
  use Ecto.Schema
  import Ecto.Changeset

  schema "animes" do
    field :nome, :string
    field :descricao, :string
    field :data_lancamento, :date
    field :imagem_url, :string
    field :episodios, :integer

    timestamps(type: :utc_datetime)
  end

end
