defmodule Aoc2026.Day2 do
  @weights %{
    "r" => %{
      "o" => 1,
      "y" => 2,
      "g" => 3,
      "b" => 4,
      "v" => 5,
      "r" => 6
    },
    "o" => %{
      "o" => 6,
      "y" => 1,
      "g" => 2,
      "b" => 3,
      "v" => 4,
      "r" => 5
    },
    "y" => %{
      "o" => 5,
      "y" => 6,
      "g" => 1,
      "b" => 2,
      "v" => 3,
      "r" => 4
    },
    "g" => %{
      "o" => 4,
      "y" => 5,
      "g" => 6,
      "b" => 1,
      "v" => 2,
      "r" => 3
    },
    "b" => %{
      "o" => 3,
      "y" => 4,
      "g" => 5,
      "b" => 6,
      "v" => 1,
      "r" => 2
    },
    "v" => %{
      "o" => 2,
      "y" => 3,
      "g" => 4,
      "b" => 5,
      "v" => 6,
      "r" => 1
    }
  }

  def part1 do
    File.read!("./input/day2.txt")
    |> String.split("", trim: true)
    |> calculate()
    |> IO.inspect()
  end

  def part2 do
    totals = File.read!("./input/day2.txt")
    |> String.split("", trim: true)
    |> Enum.frequencies()

    Enum.flat_map(["r", "v", "b", "g", "y", "o"], fn color ->
      List.duplicate(color, Map.get(totals, color, 0))
    end)
    |> calculate()
    |> IO.inspect()
  end

  defp calculate(list) do
    list
    |> Enum.reduce({0, "r"}, fn next, {total, current} ->
      current_distances = Map.get(@weights, current, %{})

      total = total + Map.get(current_distances, next, 0)

      {total, next}
    end)
    |> elem(0)
  end

end
