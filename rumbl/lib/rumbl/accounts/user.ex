# lib/rumbl/accounts/user.ex

defmodule Rumbl.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :username, :string
    timestamps()
  end

  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :username])
    |> validate_required([:name, :username])
    |> validate_length(:username, min: 1, max: 20)
    # Atividade Parte 1: só letras, números e underline
    |> validate_format(:username, ~r/^[a-zA-Z0-9_]+$/)
  end
end
