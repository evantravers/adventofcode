defmodule Advent2026.Day3 do
  @moduledoc """
  https://adventofcode.com/2026/day/3
  """

  @bounds 140

  def setup do
    with {:ok, file} <- File.read("../input/03") do
      setup_from_string(file)
    end
  end

  def setup_from_string(str) do
    str
    |> String.split("\n", trim: true)
    |> Enum.with_index
    |> Enum.reduce(%{}, fn ({str, y}, map) ->
      str
      |> String.graphemes
      |> Enum.with_index
      |> Enum.reduce(map, fn
        # {char, x}, map ->
        #   Map.put(map, {x, y}, char)
        {"#", x}, map ->
          Map.put(map, {x, y}, :"#")
        _, map ->
          map
      end)
    end)
  end

  @doc """
  Starts from top left, asks if it's possible.
  """
  def square?(map, {x, y} = topleft, size) do
    Map.has_key?(map, topleft) &&
    Map.has_key?(map, {x+size, y}) &&
    Map.has_key?(map, {x, y+size}) &&
    Map.has_key?(map, {x+size, y+size})
  end

  @doc """
  iex> "#...#
  ...>.....
  ...>.....
  ...>.....
  ...>#...#"
  ...> |> setup_from_string
  ...> |> p1
  1
  """
  def p1(map) do
    todo = Enum.to_list(map)

    # TODO: It feels like we could make the search area smaller by for a given {x,y} only searching from x..@bound and y..@bound

    todo
    |> Enum.reduce(0, fn ({topleft, _char}, sum) ->
      squares =
        for size <- 1..@bounds do
          square?(map, topleft, size)
        end
        |> Enum.count(& &1 == true) # TODO: Surely there's a more idiomatic way

      sum + squares
    end)
  end

  @doc """
  iex> "#...#
  ...>.....
  ...>.....
  ...>.....
  ...>#...#"
  ...> |> setup_from_string |> p2
  1

  iex> ".#...
  ...>....#
  ...>.....
  ...>#....
  ...>...#."
  ...> |> setup_from_string |> p2
  1

  iex> "..#..
  ...>.....
  ...>#...#
  ...>.....
  ...>..#.."
  ...> |> setup_from_string |> p2
  1

  iex> "....#..
  ...>.......
  ...>#......
  ...>.......
  ...>......#
  ...>.......
  ...>..#...."
  ...> |> setup_from_string |> p2
  1
  """
  def p2(_i), do: nil
end
