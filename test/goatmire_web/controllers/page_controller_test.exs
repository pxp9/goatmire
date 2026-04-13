defmodule GoatmireWeb.PageControllerTest do
  use GoatmireWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Upload an image"
  end
end
