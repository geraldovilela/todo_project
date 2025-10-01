defmodule TodoApi.Accounts do
  @moduledoc """
  Context para gerenciar contas de usuários.
  """

  import Ecto.Query, warn: false
  alias TodoApi.Repo
  alias TodoApi.Accounts.User

  @doc """
  Registra um novo usuário.
  """
  def register_user(attrs \\ %{}) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Busca um usuário por ID.
  """
  def get_user(id) do
    Repo.get(User, id)
  end

  @doc """
  Busca um usuário por email e senha.
  """
  def get_user_by_email_and_password(email, password) do
    user = Repo.get_by(User, email: email)
    if User.valid_password?(user, password), do: user
  end

  @doc """
  Retorna um changeset para rastrear mudanças no usuário.
  """
  def change_user(%User{} = user, attrs \\ %{}) do
    User.changeset(user, attrs)
  end
end
