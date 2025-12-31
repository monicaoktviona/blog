defmodule Blog.Account.User do
  use Ecto.Schema
  import Ecto.Changeset

  alias Blog.{Content, Account}

  schema "users" do
    field :name, :string
    field :password_hash, :string

    has_many :contacts, Account.Contact
    has_many :posts, Content.Post, foreign_key: :author_id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(attrs) do
    %__MODULE__{}
    |> changeset(attrs)
  end

  @doc false
  def changeset(%__MODULE__{} = user, attrs) do
    attrs =
      attrs
      |> Map.put(:password_hash, Comeonin.Argon2.hashpwsalt(attrs.password))
    user
    |> cast(attrs, [:name, :password_hash])
    |> validate_required([:name, :password_hash])
  end
end
