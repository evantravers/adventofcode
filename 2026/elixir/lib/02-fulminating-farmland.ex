defmodule Advent2026.Day2 do
  @moduledoc """
  https://adventofcode.com/2026/day/2
  """

  @waypoints %{ r: 0, o: 1, y: 2, g: 3, b: 4, v: 5 }

  @doc """
  iex> distance(:r, :o)
  1
  iex> distance(:r, :r)
  6
  iex> distance(:b, :r)
  2
  iex> distance(:o, :b)
  3
  iex> distance(:o, :o)
  6
  iex> distance(:y, :r)
  4

  Let's test the tracing from the example
  iex> distance(:r, :o)
  1
  iex> distance(:o, :b)
  3
  iex> distance(:b, :b)
  6
  iex> distance(:b, :v)
  1
  iex> distance(:v, :b)
  5
  """
  def distance(prev, next) do
    first = Map.get(@waypoints, prev)
    last = Map.get(@waypoints, next)

    dist = last - first

    if dist > 0 do
      dist
    else
      6 + dist
    end
  end

  def setup() do
    with {:ok, file} <- File.read("../input/02") do
      file
      |> String.graphemes
      |> Enum.map(&String.to_atom/1)
      |> Enum.reject(& &1 == :"\n")
    end
  end

  def travel(input), do: travel(input, [:r], 0)
  def travel([], _visited, sum), do: sum
  def travel([next|instructions], [last|_l] = visited, sum) do
    travel(instructions, [next|visited], sum + distance(last, next))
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

  def munge_input(input) do
    counts = Enum.frequencies(input)

    List.duplicate(:r, Map.get(counts, :r, 0)) ++
    List.duplicate(:v, Map.get(counts, :v, 0)) ++
    List.duplicate(:b, Map.get(counts, :b, 0)) ++
    List.duplicate(:g, Map.get(counts, :g, 0)) ++
    List.duplicate(:y, Map.get(counts, :y, 0)) ++
    List.duplicate(:o, Map.get(counts, :o, 0))
  end

  @doc """
  working theory: red first, then as many v (farthest from r), then as many v... basically check for the ones behind you on the scale.
  """
  def p2(input) do
    input
    |> munge_input()
    |> travel
  end
end
