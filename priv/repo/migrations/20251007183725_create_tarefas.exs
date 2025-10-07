defmodule Crud.Repo.Migrations.CreateTarefas do
  use Ecto.Migration

  def change do
    create table(:tarefas) do
      add :titulo, :string
      add :concluida, :boolean, default: false, null: false

      timestamps(type: :utc_datetime)
    end
  end
end
