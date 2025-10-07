defmodule Crud.TarefasFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Crud.Tarefas` context.
  """

  @doc """
  Generate a tarefa.
  """
  def tarefa_fixture(attrs \\ %{}) do
    {:ok, tarefa} =
      attrs
      |> Enum.into(%{
        concluida: true,
        titulo: "some titulo"
      })
      |> Crud.Tarefas.create_tarefa()

    tarefa
  end
end
