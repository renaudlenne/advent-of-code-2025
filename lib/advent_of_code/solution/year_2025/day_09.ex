defmodule AdventOfCode.Solution.Year2025.Day09 do
  def area([[x1, y1], [x2, y2]]) do
    (abs(x1 - x2)+1) * (abs(y1 - y2)+1)
  end

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      line
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
    end)
    |> AdventOfCode.Utils.comb(2)
    |> Enum.map(&area/1)
    |> Enum.max()
  end

  def part2(input) do
    coordinates = input
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      line
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
    end)

    segments = coordinates
    |> Enum.chunk_every(2, 1, [hd(coordinates)])

    coordinates
    |> AdventOfCode.Utils.comb(2)
    |> Enum.filter(fn [[x1, y1], [x2, y2]] ->
      [[x1, y1], [x1, y2], [x2, y2], [x2, y1]]
      |> Enum.all?(&(AdventOfCode.Utils.point_in_polygon(&1, coordinates)))
    end)
    |> Enum.sort_by(&area/1, :desc)
    |> Enum.find(fn [[x1, y1], [x2, y2]] ->
      [[x1, y1], [x1, y2], [x2, y2], [x2, y1]]
      |> Enum.chunk_every(2, 1, [[x1, y1]])
      |> Enum.all?(fn segment_candidate ->
        segments
        |> Enum.any?(&(AdventOfCode.Utils.segments_intersect?(&1, segment_candidate)))
        |> then(&!/1)
      end)
    end)
    |> area()
  end
end
