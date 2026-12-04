defmodule Advent2026.Day4 do
  @moduledoc """
  https://adventofcode.com/2026/day/4
  """

  @colors [:r, :o, :y, :g, :b, :v]

  def setup do
    with {:ok, file} <- File.read("../input/04") do
      file
      |> String.split("\n", trim: true)
      |> Enum.map(&process_string/1)
    end
  end

  def process_string(str) do
    str
    |> String.graphemes()
    |> Enum.map(&String.to_atom/1)
  end

  @doc """
  The barcode o??v???y requires a minimum of five instructions to reproduce, such as ovyvo. These instructions would cause the barcode printer to produce ovyvoovy.

  iex> "o??v???y" |> process_string
  ...> |> find_minimum_instructions
  5

  The barcode ??bg?v?? requires a minimum of four instructions; one way to do this is with bvbg, producing bvbgbvbg.

  iex> "??bg?v??" |> process_string
  ...> |> find_minimum_instructions
  4

  The barcode ??b????? requires a minimum of one instruction, b, which produces bbbbbbbb.

  iex> "??b?????" |> process_string
  ...> |> find_minimum_instructions
  1

  Theory:
  - collapse the known chars from o??v???y -> ovy
  - the solution can't violate that order
  """
  def find_minimum_instructions(list_of_atoms) do
    chars = list_of_atoms |> Enum.uniq |> Enum.reject(& &1 == :"?")
  end

  def p1(list_of_instructions) do
    list_of_instructions
    |> Enum.map(&find_minimum_instructions/1)
    |> Enum.sum
  end
  def p2(_i), do: nil
end
