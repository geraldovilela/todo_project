defmodule TodoApiWeb.Api.TodoController do
  use TodoApiWeb, :controller

  alias TodoApi.Todos
  alias TodoApiWeb.Auth.Guardian

  action_fallback(TodoApiWeb.FallbackController)

  def index(conn, params) do
    user = Guardian.Plug.current_resource(conn)

    todos =
      case params do
        %{"status" => "completed"} ->
          Todos.list_user_todos_by_status(user.id, true)

        %{"status" => "pending"} ->
          Todos.list_user_todos_by_status(user.id, false)

        _ ->
          Todos.list_user_todos(user.id)
      end

    json(conn, %{todos: render_todos(todos)})
  end

  def create(conn, %{"todo" => todo_params}) do
    user = Guardian.Plug.current_resource(conn)
    todo_params = Map.put(todo_params, "user_id", user.id)

    case Todos.create_todo(todo_params) do
      {:ok, todo} ->
        conn
        |> put_status(:created)
        |> json(%{
          message: "Todo criado com sucesso",
          todo: render_todo(todo)
        })

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: translate_errors(changeset)})
    end
  end

  def show(conn, %{"id" => id}) do
    user = Guardian.Plug.current_resource(conn)

    try do
      todo = Todos.get_user_todo!(id, user.id)
      json(conn, %{todo: render_todo(todo)})
    rescue
      Ecto.NoResultsError ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Todo não encontrado"})
    end
  end

  def update(conn, %{"id" => id, "todo" => todo_params}) do
    user = Guardian.Plug.current_resource(conn)

    try do
      todo = Todos.get_user_todo!(id, user.id)

      case Todos.update_todo(todo, todo_params) do
        {:ok, updated_todo} ->
          json(conn, %{
            message: "Todo atualizado com sucesso",
            todo: render_todo(updated_todo)
          })

        {:error, changeset} ->
          conn
          |> put_status(:unprocessable_entity)
          |> json(%{errors: translate_errors(changeset)})
      end
    rescue
      Ecto.NoResultsError ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Todo não encontrado"})
    end
  end

  def delete(conn, %{"id" => id}) do
    user = Guardian.Plug.current_resource(conn)

    try do
      todo = Todos.get_user_todo!(id, user.id)
      {:ok, _todo} = Todos.delete_todo(todo)

      conn
      |> put_status(:ok)
      |> json(%{message: "Todo deletado com sucesso"})
    rescue
      Ecto.NoResultsError ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Todo não encontrado"})
    end
  end

  def toggle(conn, %{"id" => id}) do
    user = Guardian.Plug.current_resource(conn)

    try do
      todo = Todos.get_user_todo!(id, user.id)
      {:ok, updated_todo} = Todos.update_todo(todo, %{completed: !todo.completed})

      json(conn, %{
        message: "Status atualizado com sucesso",
        todo: render_todo(updated_todo)
      })
    rescue
      Ecto.NoResultsError ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "Todo não encontrado"})
    end
  end

  def stats(conn, _params) do
    user = Guardian.Plug.current_resource(conn)

    stats = %{
      total: Todos.count_user_todos(user.id),
      completed: Todos.count_completed_todos(user.id),
      pending: Todos.count_pending_todos(user.id)
    }

    json(conn, %{stats: stats})
  end

  defp render_todo(todo) do
    %{
      id: todo.id,
      title: todo.title,
      completed: todo.completed,
      created_at: todo.inserted_at,
      updated_at: todo.updated_at
    }
  end

  defp render_todos(todos) do
    Enum.map(todos, &render_todo/1)
  end

  defp translate_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
      Regex.replace(~r"%{(\w+)}", msg, fn _, key ->
        opts |> Keyword.get(String.to_existing_atom(key), key) |> to_string()
      end)
    end)
  end
end
