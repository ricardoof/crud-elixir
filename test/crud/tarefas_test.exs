defmodule Crud.TarefasTest do
  use Crud.DataCase

  alias Crud.Tarefas

  describe "tarefas" do
    alias Crud.Tarefas.Tarefa

    import Crud.TarefasFixtures

    @invalid_attrs %{titulo: nil, concluida: nil}

    test "list_tarefas/0 returns all tarefas" do
      tarefa = tarefa_fixture()
      assert Tarefas.list_tarefas() == [tarefa]
    end

    test "get_tarefa!/1 returns the tarefa with given id" do
      tarefa = tarefa_fixture()
      assert Tarefas.get_tarefa!(tarefa.id) == tarefa
    end

    test "create_tarefa/1 with valid data creates a tarefa" do
      valid_attrs = %{titulo: "some titulo", concluida: true}

      assert {:ok, %Tarefa{} = tarefa} = Tarefas.create_tarefa(valid_attrs)
      assert tarefa.titulo == "some titulo"
      assert tarefa.concluida == true
    end

    test "create_tarefa/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Tarefas.create_tarefa(@invalid_attrs)
    end

    test "update_tarefa/2 with valid data updates the tarefa" do
      tarefa = tarefa_fixture()
      update_attrs = %{titulo: "some updated titulo", concluida: false}

      assert {:ok, %Tarefa{} = tarefa} = Tarefas.update_tarefa(tarefa, update_attrs)
      assert tarefa.titulo == "some updated titulo"
      assert tarefa.concluida == false
    end

    test "update_tarefa/2 with invalid data returns error changeset" do
      tarefa = tarefa_fixture()
      assert {:error, %Ecto.Changeset{}} = Tarefas.update_tarefa(tarefa, @invalid_attrs)
      assert tarefa == Tarefas.get_tarefa!(tarefa.id)
    end

    test "delete_tarefa/1 deletes the tarefa" do
      tarefa = tarefa_fixture()
      assert {:ok, %Tarefa{}} = Tarefas.delete_tarefa(tarefa)
      assert_raise Ecto.NoResultsError, fn -> Tarefas.get_tarefa!(tarefa.id) end
    end

    test "change_tarefa/1 returns a tarefa changeset" do
      tarefa = tarefa_fixture()
      assert %Ecto.Changeset{} = Tarefas.change_tarefa(tarefa)
    end
  end
end
