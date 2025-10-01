defmodule TodoApiWeb.Api.HealthController do
  use TodoApiWeb, :controller

  def health(conn, _params) do
    case TodoApi.Repo.query("SELECT 1") do
      {:ok, _} ->
        json(conn, %{
          status: "healthy",
          timestamp: DateTime.utc_now(),
          database: "connected",
          version: "1.0.0"
        })
      {:error, _} ->
        conn
        |> put_status(:service_unavailable)
        |> json(%{
          status: "unhealthy",
          timestamp: DateTime.utc_now(),
          database: "disconnected",
          version: "1.0.0"
        })
    end
  end
end
