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

  @doc """
  iex> p1([ :o, :b, :b, :v, :b ])
  15

  iex> p1([ :r, :o, :y, :g, :b, :v ])
  11

  iex> p1([ :v, :b, :g, :y, :o, :r ])
  30

  iex> p1([ :v, :v, :v, :v, :v, :v ])
  35
  """
  def p1(input) do
    input
  end
  def p2(_i) do
    nil
  end
end
