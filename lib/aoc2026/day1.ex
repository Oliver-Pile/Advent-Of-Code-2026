defmodule Aoc2026.Day1 do
  def part1() do
    Aoc2026.get_file_lines("./input/day1.txt")
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {k, _} ->
      String.to_integer(k)
    end)
    |> Enum.reduce(fn v, acc ->
      acc * v
    end)
    |> IO.inspect()
  end
end
