defmodule TodoApiWeb.Api.AuthController do
  use TodoApiWeb, :controller

  alias TodoApi.Accounts
  alias TodoApiWeb.Auth.Guardian


  def login(conn, %{"email" => email, "password" => password}) do
    case Accounts.get_user_by_email_and_password(email, password) do
      %Accounts.User{} = user ->
        {:ok, token, _claims} = Guardian.encode_and_sign(user)

        conn
        |> json(%{
          message: "Login realizado com sucesso",
          user: %{
            id: user.id,
            email: user.email
          },
          token: token
        })

      nil ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Email ou senha inválidos"})
    end
  end

  def logout(conn, _params) do
    token = Guardian.Plug.current_token(conn)
    Guardian.revoke(token)

    conn
    |> json(%{message: "Logout realizado com sucesso"})
  end

  def me(conn, _params) do
    user = Guardian.Plug.current_resource(conn)

    conn
    |> json(%{
      user: %{
        id: user.id,
        email: user.email
      }
    })
  end
end
