defmodule TodoApi.Todos.Todo do
  use Ecto.Schema
  import Ecto.Changeset

  schema "todos" do
    field :title, :string
    field :completed, :boolean, default: false
    field :user_id, :id

    timestamps()
  end

  def changeset(todo, attrs) do
    todo
    |> cast(attrs, [:title, :completed, :user_id])
    |> validate_required([:title, :user_id])
    |> validate_length(:title, min: 1, max: 255, message: "deve ter entre 1 e 255 caracteres")
  end
end

defmodule TodoApi.Todos do
  @moduledoc """
  Context para gerenciar Todos.
  """

  import Ecto.Query, warn: false
  alias TodoApi.Repo
  alias TodoApi.Todos.Todo

  @doc """
  Lista todos os todos de um usuário específico.
  """
  def list_user_todos(user_id) do
    Todo
    |> where(user_id: ^user_id)
    |> order_by([t], desc: t.inserted_at)
    |> Repo.all()
  end

  @doc """
  Lista todos por status.
  """
  def list_user_todos_by_status(user_id, completed) do
    Todo
    |> where(user_id: ^user_id, completed: ^completed)
    |> order_by([t], desc: t.inserted_at)
    |> Repo.all()
  end

  @doc """
  Busca um todo específico do usuário.
  """
  def get_user_todo!(id, user_id) do
    Todo
    |> where(id: ^id, user_id: ^user_id)
    |> Repo.one!()
  end

  @doc """
  Cria um novo todo.
  """
  def create_todo(attrs \\ %{}) do
    %Todo{}
    |> Todo.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Atualiza um todo existente.
  """
  def update_todo(%Todo{} = todo, attrs) do
    todo
    |> Todo.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deleta um todo.
  """
  def delete_todo(%Todo{} = todo) do
    Repo.delete(todo)
  end

  @doc """
  Retorna um changeset para rastrear mudanças no todo.
  """
  def change_todo(%Todo{} = todo, attrs \\ %{}) do
    Todo.changeset(todo, attrs)
  end

  @doc """
  Conta todos os todos de um usuário.
  """
  def count_user_todos(user_id) do
    Todo
    |> where(user_id: ^user_id)
    |> Repo.aggregate(:count, :id)
  end

  @doc """
  Conta todos completados de um usuário.
  """
  def count_completed_todos(user_id) do
    Todo
    |> where(user_id: ^user_id, completed: true)
    |> Repo.aggregate(:count, :id)
  end

  @doc """
  Conta todos pendentes de um usuário.
  """
  def count_pending_todos(user_id) do
    Todo
    |> where(user_id: ^user_id, completed: false)
    |> Repo.aggregate(:count, :id)
  end
end
