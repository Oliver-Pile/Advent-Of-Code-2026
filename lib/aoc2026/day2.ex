defmodule Aoc2026.Day2 do
  @distances %{
    "r" => 0,
    "o" => 1,
    "y" => 2,
    "g" => 3,
    "b" => 4,
    "v" => 5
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
      delta = @distances[next] - @distances[current]

      looped_delta = if delta < 1 do
        delta + 6
      else
        delta
      end


      {total + looped_delta, next}
    end)
    |> elem(0)
  end

end
