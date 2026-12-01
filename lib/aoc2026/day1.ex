defmodule Aoc2026.Day1 do
  def part1 do
    mult_ids(:desc)
    |> IO.inspect(label: "part 1")
  end

  def part2 do
    mult_ids(:asc)
    |> IO.inspect(label: "part 2")
  end

  defp mult_ids(dir) do
    Aoc2026.get_file_lines("./input/day1.txt")
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, dir)
    |> Enum.take(3)
    |> Enum.map(fn {k, _} ->
      String.to_integer(k)
    end)
    |> Enum.reduce(fn v, acc ->
      acc * v
    end)
  end
end
