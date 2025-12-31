defmodule Blog.AccountFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Blog.Account` context.
  """

  @doc """
  Generate a user.
  """
  def user_fixture(attrs \\ %{}) do
    {:ok, user} =
      attrs
      |> Enum.into(%{
        Contact: "some Contact",
        contacts: "some contacts",
        name: "some name",
        password_hash: "some password_hash",
        type: "some type",
        value: "some value"
      })
      |> Blog.Account.create_user()

    user
  end
end
