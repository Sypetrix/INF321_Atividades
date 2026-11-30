defmodule RumblWeb.VideoControllerTest do
  use RumblWeb.ConnCase

  test "GET /videos", %{conn: conn} do
    conn = get(conn, ~p"/videos")
    assert html_response(conn, 200) =~ "Elixir Conf Keynote"
  end

  test "GET /videos/1", %{conn: conn} do
    conn = get(conn, ~p"/videos/1")
    assert html_response(conn, 200) =~ "Vídeo 1"
  end
end
