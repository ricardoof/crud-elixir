defmodule Crud.Tarefas.Tarefa do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tarefas" do
    field :titulo, :string
    field :concluida, :boolean, default: false

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(tarefa, attrs) do
    tarefa
    |> cast(attrs, [:titulo, :concluida])
    |> validate_required([:titulo, :concluida])
  end
end
