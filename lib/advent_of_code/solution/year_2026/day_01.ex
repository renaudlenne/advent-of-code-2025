defmodule AdventOfCode.Solution.Year2026.Day01 do

  def get_product_first_three(input, order \\ :asc) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, count} -> count end, order)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {nb, _}, acc -> nb * acc end)
  end

  def part1(input) do
    get_product_first_three(input, :desc)
  end

  def part2(input) do
    get_product_first_three(input)
  end
end
