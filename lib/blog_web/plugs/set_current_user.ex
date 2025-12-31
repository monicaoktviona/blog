# lib/blog_web/plugs/set_current_user.ex
defmodule BlogWeb.Plugs.SetCurrentUser do
  def init(opts), do: opts

  def call(conn, _opts) do
    user = Blog.Account.get_user!(1)

      IO.inspect(user, label: "here user")
    if user do
      Absinthe.Plug.put_options(conn,
        # context: %{current_user: user}
        context: %{current_user: %{admin: true}}
      )
    else
      conn
    end
  end
end
