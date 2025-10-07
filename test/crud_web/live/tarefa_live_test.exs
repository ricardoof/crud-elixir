defmodule CrudWeb.TarefaLiveTest do
  use CrudWeb.ConnCase

  import Phoenix.LiveViewTest
  import Crud.TarefasFixtures

  @create_attrs %{titulo: "some titulo", concluida: true}
  @update_attrs %{titulo: "some updated titulo", concluida: false}
  @invalid_attrs %{titulo: nil, concluida: false}
  defp create_tarefa(_) do
    tarefa = tarefa_fixture()

    %{tarefa: tarefa}
  end

  describe "Index" do
    setup [:create_tarefa]

    test "lists all tarefas", %{conn: conn, tarefa: tarefa} do
      {:ok, _index_live, html} = live(conn, ~p"/tarefas")

      assert html =~ "Listing Tarefas"
      assert html =~ tarefa.titulo
    end

    test "saves new tarefa", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/tarefas")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Tarefa")
               |> render_click()
               |> follow_redirect(conn, ~p"/tarefas/new")

      assert render(form_live) =~ "New Tarefa"

      assert form_live
             |> form("#tarefa-form", tarefa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#tarefa-form", tarefa: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/tarefas")

      html = render(index_live)
      assert html =~ "Tarefa created successfully"
      assert html =~ "some titulo"
    end

    test "updates tarefa in listing", %{conn: conn, tarefa: tarefa} do
      {:ok, index_live, _html} = live(conn, ~p"/tarefas")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#tarefas-#{tarefa.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/tarefas/#{tarefa}/edit")

      assert render(form_live) =~ "Edit Tarefa"

      assert form_live
             |> form("#tarefa-form", tarefa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#tarefa-form", tarefa: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/tarefas")

      html = render(index_live)
      assert html =~ "Tarefa updated successfully"
      assert html =~ "some updated titulo"
    end

    test "deletes tarefa in listing", %{conn: conn, tarefa: tarefa} do
      {:ok, index_live, _html} = live(conn, ~p"/tarefas")

      assert index_live |> element("#tarefas-#{tarefa.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#tarefas-#{tarefa.id}")
    end
  end

  describe "Show" do
    setup [:create_tarefa]

    test "displays tarefa", %{conn: conn, tarefa: tarefa} do
      {:ok, _show_live, html} = live(conn, ~p"/tarefas/#{tarefa}")

      assert html =~ "Show Tarefa"
      assert html =~ tarefa.titulo
    end

    test "updates tarefa and returns to show", %{conn: conn, tarefa: tarefa} do
      {:ok, show_live, _html} = live(conn, ~p"/tarefas/#{tarefa}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/tarefas/#{tarefa}/edit?return_to=show")

      assert render(form_live) =~ "Edit Tarefa"

      assert form_live
             |> form("#tarefa-form", tarefa: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#tarefa-form", tarefa: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/tarefas/#{tarefa}")

      html = render(show_live)
      assert html =~ "Tarefa updated successfully"
      assert html =~ "some updated titulo"
    end
  end
end
