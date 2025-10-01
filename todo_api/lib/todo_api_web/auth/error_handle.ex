defmodule TodoApiWeb.Auth.ErrorHandler do
  use TodoApiWeb, :controller

  @behaviour Guardian.Plug.ErrorHandler

  @impl Guardian.Plug.ErrorHandler
  def auth_error(conn, {type, _reason}, _opts) do
    body = Jason.encode!(%{error: to_string(type), message: "Authentication required"})

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(401, body)
  end
end
