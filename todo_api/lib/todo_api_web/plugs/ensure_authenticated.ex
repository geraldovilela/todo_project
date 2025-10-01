defmodule TodoApiWeb.Plugs.EnsureAuthenticated do
  use Guardian.Plug.Pipeline,
    otp_app: :todo_api,
    error_handler: TodoApiWeb.Auth.ErrorHandler,
    module: TodoApiWeb.Auth.Guardian

  plug(Guardian.Plug.EnsureAuthenticated)
end
