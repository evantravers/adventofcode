defmodule Advent2026.Day1 do
  @moduledoc "https://adventofcode.com/2026/day/1"

  def setup do
    with {:ok, file} <- File.read("../input/01") do
      file
    end
  end

  def take_3(input, count) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(count)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(&Kernel.*/2)
  end

  @doc """
  identify the three most common IDs in the list. For example:

  iex> "57
  ...>57
  ...>55
  ...>57
  ...>76
  ...>78
  ...>57
  ...>45
  ...>43
  ...>78
  ...>43
  ...>76
  ...>43
  ...>78
  ...>57
  ...>45
  ...>57
  ...>76
  ...>43
  ...>43
  ...>76
  ...>"
  ...> |> p1
  186276

  In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)

  Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?
  """
  def p1(input) do
    take_3(input, -3)
  end

  def p2(input) do
    take_3(input, 3)
  end
end
