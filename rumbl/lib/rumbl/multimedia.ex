# lib/rumbl/multimedia.ex

defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{
        id: "1",
        title: "Elixir Conf Keynote",
        url: "https://www.youtube.com/results?search_query=elixirconf+keynote"
      },
      %Video{
        id: "2",
        title: "Phoenix 1.8 Features",
        url: "https://www.youtube.com/results?search_query=phoenix+1.8+features"
      }
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
