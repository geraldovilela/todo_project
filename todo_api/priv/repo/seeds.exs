# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     TodoApi.Repo.insert!(%TodoApi.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias TodoApi.Accounts

# Create a seed user
user_attrs = %{
  email: "admin@todoapp.com",
  password: "admin123"
}

case Accounts.register_user(user_attrs) do
  {:ok, user} ->
    IO.puts("✅ Seed user created successfully!")
    IO.puts("Email: #{user.email}")
    IO.puts("ID: #{user.id}")
  {:error, changeset} ->
    IO.puts("❌ Error creating seed user:")
    IO.inspect(changeset.errors)
end