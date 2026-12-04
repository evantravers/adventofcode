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

  @doc """
  The barcode o??v???y requires a minimum of five instructions to reproduce, such as ovyvo. These instructions would cause the barcode printer to produce ovyvoovy.

  iex> "o??v???y" |> String.graphemes |> List.wrap
  ...> |> p1
  5

  The barcode ??bg?v?? requires a minimum of four instructions; one way to do this is with bvbg, producing bvbgbvbg.

  iex> "??bg?v??" |> String.graphemes |> List.wrap
  ...> |> p1
  4

  The barcode ??b????? requires a minimum of one instruction, b, which produces bbbbbbbb.

  iex> "??b?????" |> String.graphemes |> List.wrap
  ...> |> p1
  1
  """
  def p1(list_of_instructions) do
    nil
  end
  def p2(_i), do: nil
end
