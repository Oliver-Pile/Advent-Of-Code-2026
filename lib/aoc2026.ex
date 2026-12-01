defmodule Aoc2026 do
    def get_file_lines(path) do
    File.read!(path)
    |> String.split("\n", trim: true)
  end
end
