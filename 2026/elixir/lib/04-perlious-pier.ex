defmodule Advent2026.Day4 do
  @moduledoc """
  https://adventofcode.com/2026/day/4
  """

  def setup do
    with {:ok, file} <- File.read("../input/04") do
      file
      |> String.split("\n", trim: true)
      |> Enum.map(&String.graphemes/1)
    end
  end

  def p1(_i), do: nil
  def p2(_i), do: nil
end
