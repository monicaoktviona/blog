# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Blog.Repo.insert!(%Blog.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

# alias Blog.Content

# posts = [
#   %{
#     title: "Hello Phoenix",
#     body: "Phoenix is awesome",
#     published_at: ~N[2023-01-01 10:00:00]
#   },
#   %{
#     title: "Intro to Absinthe",
#     body: "GraphQL with Elixir",
#     published_at: ~N[2023-01-02 10:00:00]
#   },
#   %{
#     title: "Ecto Basics",
#     body: "Schemas, changesets, repos",
#     published_at: ~N[2023-01-03 10:00:00]
#   },
#   %{
#     title: "Contexts Explained",
#     body: "Why Phoenix uses contexts",
#     published_at: ~N[2023-01-04 10:00:00]
#   },
#   %{
#     title: "Seeding Data",
#     body: "How to seed your database",
#     published_at: ~N[2023-01-05 10:00:00]
#   }
# ]

# Enum.each(posts, fn post ->
#   Content.create_post(post)
# end)


alias Blog.{Account, Content}

user =
  %Account.User{}
  |> Account.User.changeset(%{name: "Test", password: "test"})
  |> Blog.Repo.insert!

user
|> Ecto.build_assoc(:contacts, %{type: "email", value: "test@test.com"})
|> Blog.Repo.insert!

Content.create_post(user, %{title: "Test Post", body: "Lorem Ipsum", published_at: ~N[2017-10-26 10:00:00]})
