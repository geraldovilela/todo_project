defmodule TodoApiWeb.Router do
  use TodoApiWeb, :router

  pipeline :api do
    plug(:accepts, ["json"])
    plug(CORSPlug,
      origin: ["http://localhost:3000", "http://localhost:5173"],
      max_age: 86400,
      methods: ["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"],
      headers: ["Authorization", "Content-Type", "Accept"]
    )
  end

  pipeline :api_authenticated do
    plug(TodoApiWeb.Auth.Pipeline)
    plug(TodoApiWeb.Plugs.EnsureAuthenticated)
  end

  scope "/api", TodoApiWeb.Api do
    pipe_through(:api)

    get("/health", HealthController, :health)
    post("/login", AuthController, :login)
  end

  scope "/api", TodoApiWeb.Api do
    pipe_through([:api, :api_authenticated])

    post("/logout", AuthController, :logout)
    get("/me", AuthController, :me)

    resources("/todos", TodoController, except: [:new, :edit])
    post("/todos/:id/toggle", TodoController, :toggle)
    get("/todos/stats", TodoController, :stats)
  end
end
