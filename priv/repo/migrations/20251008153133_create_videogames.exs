defmodule Crud.Repo.Migrations.CreateVideogames do
  use Ecto.Migration

  def change do
    create table(:videogames) do
      add :nome, :string
      add :descricao, :text
      add :data_lancamento, :date
      add :imagem_url, :string
      add :plataformas, :string

      timestamps()
    end
  end
end
