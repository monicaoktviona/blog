defmodule Blog.Account.Contact do
  use Ecto.Schema
  import Ecto.Changeset

  schema "contacts" do
    field :type, :string
    field :value, :string

    belongs_to :user, Blog.Account.User

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(attrs) do
    %__MODULE__{}
    |> changeset(attrs)
  end

  @doc false
  def changeset(%__MODULE__{} = contact, attrs) do
    contact
    |> cast(attrs, [:type, :value])
    |> validate_required([:type, :value])
  end
end
