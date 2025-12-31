defmodule Blog.Repo.Migrations.CreateContacts do
  use Ecto.Migration

  def change do
    create table(:contacts) do
      add :type, :string
      add :value, :string

      timestamps(type: :utc_datetime)
    end
  end
end
