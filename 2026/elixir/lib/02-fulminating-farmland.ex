defmodule Advent2026.Day2 do
  @moduledoc """
  https://adventofcode.com/2026/day/2
  """

  @waypoints %{ r: 1, o: 2, y: 3, g: 4, b: 5, v: 6 }

  @doc """
  iex> distance(:r, :o)
  1
  iex> distance(:r, :r)
  6
  """
  def distance(current, next) when current == next, do: 6
  def distance(current, next) do
    abs(Map.get(@waypoints, current) - Map.get(@waypoints, next))
  end

  def setup() do
    with {:ok, file} <- File.read("../input/02") do
      file
      |> String.split("", trim: true)
      |> Enum.map(&String.to_atom/1)
    end
  end

  def travel(input), do: travel(input, [:r], 0)
  def travel([], _visited, sum), do: sum
  def travel([next|instructions], [last|_l] = visited, sum) do
    travel(instructions, [next|visited], sum + distance(next, last))
  end

  @doc """
  iex> p1([ :o, :b, :b, :v, :b ])
  16

  iex> p1([ :r, :o, :y, :g, :b, :v ])
  11

  iex> p1([ :v, :b, :g, :y, :o, :r ])
  30

  iex> p1([ :v, :v, :v, :v, :v, :v ])
  35
  """
  def p1(input), do: travel(input)
  def p2(_i) do
    nil
  end
end
