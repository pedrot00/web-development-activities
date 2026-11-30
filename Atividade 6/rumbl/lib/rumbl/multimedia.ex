
defmodule Rumbl.Multimedia do
  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{
        id: "1",
        title: "Introdução ao Elixir",
        url: "https://www.youtube.com/embed/UC4cIIHry1I"
      },
      %Video{
        id: "2",
        title: "Conhecendo o Phoenix",
        url: "https://www.youtube.com/embed/uyV7NM8tOa4"
      },
      %Video{
        id: "3",
        title: "Construindo aplicações web",
        url: "https://www.youtube.com/embed/TKLYeVPdcvk"
      }
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video ->
      video.id == id
    end)
  end
end
