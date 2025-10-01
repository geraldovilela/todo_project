defmodule TodoApiWeb.Auth.Pipeline do
  use Guardian.Plug.Pipeline,
    otp_app: :todo_api,
    error_handler: TodoApiWeb.Auth.ErrorHandler,
    module: TodoApiWeb.Auth.Guardian

  plug(Guardian.Plug.VerifyHeader, scheme: "Bearer")
  plug(Guardian.Plug.LoadResource, allow_blank: true)
end
