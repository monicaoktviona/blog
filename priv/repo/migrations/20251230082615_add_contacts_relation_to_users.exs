defmodule Blog.Repo.Migrations.AddContactsRelationToUsers do
  use Ecto.Migration

  def change do
    alter table(:contacts) do
      add :user_id, references(:users, on_delete: :nothing)
    end

    create index(:contacts, [:user_id])
  end
end
