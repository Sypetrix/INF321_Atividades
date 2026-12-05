defmodule RumblWeb.UserControllerTest do
  use RumblWeb.ConnCase

  alias Rumbl.Accounts
  alias Rumbl.Accounts.User

  test "changeset rejeita username com caracteres especiais" do
    changeset = Accounts.change_user(%User{}, %{name: "Test", username: "user@invalid!"})
    refute changeset.valid?
    assert {"has invalid format", _} = changeset.errors[:username]
  end

  test "POST /users cria e lista o usuário", %{conn: conn} do
    conn = post(conn, ~p"/users", user: %{name: "José", username: "josevalim"})
    assert redirected_to(conn) == ~p"/users"

    conn = get(recycle(conn), ~p"/users")
    assert html_response(conn, 200) =~ "José"
  end

  test "POST /users com espaço no username mostra o erro", %{conn: conn} do
    conn = post(conn, ~p"/users", user: %{name: "José", username: "jose valim"})
    html = html_response(conn, 200)
    assert html =~ "Oops, something went wrong!"
    assert html =~ "has invalid format"
  end

  test "PUT /users/:id altera no banco", %{conn: conn} do
    {:ok, user} = Accounts.create_user(%{name: "Bruce", username: "redrapids"})

    conn = put(conn, ~p"/users/#{user}", user: %{name: "Bruce Tate"})
    assert redirected_to(conn) == ~p"/users"
    assert Accounts.get_user!(user.id).name == "Bruce Tate"
  end

  test "PUT /users/:id inválido mostra o erro na edição", %{conn: conn} do
    {:ok, user} = Accounts.create_user(%{name: "Bruce", username: "redrapids"})

    conn = put(conn, ~p"/users/#{user}", user: %{username: "red rapids"})
    assert html_response(conn, 200) =~ "has invalid format"
    assert Accounts.get_user!(user.id).username == "redrapids"
  end

  test "DELETE /users/:id remove do banco", %{conn: conn} do
    {:ok, user} = Accounts.create_user(%{name: "Chris", username: "mccord"})

    conn = delete(conn, ~p"/users/#{user}")
    assert redirected_to(conn) == ~p"/users"
    assert Accounts.get_user(user.id) == nil
  end
end
