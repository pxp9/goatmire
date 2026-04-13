defmodule GoatmireWeb.DeviceGalleryChannelTest do
  use GoatmireWeb.ChannelCase

  setup do
    {:ok, _, socket} =
      GoatmireWeb.DeviceSocket
      |> socket("device_id", %{some: :assign})
      |> subscribe_and_join(GoatmireWeb.DeviceGalleryChannel, "device_gallery")

    %{socket: socket}
  end

  test "join succeeds", %{socket: socket} do
    assert socket.topic == "device_gallery"
  end
end
