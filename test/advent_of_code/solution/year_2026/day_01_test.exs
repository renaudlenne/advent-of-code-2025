defmodule AdventOfCode.Solution.Year2026.Day01Test do
  use ExUnit.Case, async: true

  import AdventOfCode.Solution.Year2026.Day01

  setup do
    [
      input: """
      57
      57
      55
      57
      76
      78
      57
      45
      43
      78
      43
      76
      43
      78
      57
      45
      57
      76
      43
      43
      76
      """
    ]
  end

  test "part1", %{input: input} do
    result = part1(input)

    assert result == 186276
  end

  test "part2", %{input: input} do
    result = part2(input)

    assert result == 193050
  end
end
