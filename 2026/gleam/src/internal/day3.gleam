import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/set
import gleam/string

pub fn solve(input: String) -> Result(Nil, String) {
  let trees_by_xy = parse_trees(input)

  let num_squares = count_squares(trees_by_xy)
  let num_rotated_squares = count_rotated_squares(trees_by_xy)

  io.println("Part 1: " <> int.to_string(num_squares))
  io.println("Part 2: " <> int.to_string(num_rotated_squares))

  Ok(Nil)
}

pub fn parse_trees(input: String) -> set.Set(#(Int, Int)) {
  input
  |> string.split("\n")
  |> list.map(string.trim)
  |> list.map(string.split(_, ""))
  |> list.filter(fn(row) { !list.is_empty(row) })
  |> list.index_fold(set.new(), fn(trees_by_xy, row, y) {
    list.index_fold(row, trees_by_xy, fn(trees_by_xy, char, x) {
      case char {
        "#" -> trees_by_xy |> set.insert(#(x, y))
        _ -> trees_by_xy
      }
    })
  })
}

pub fn count_squares(trees_by_xy: set.Set(#(Int, Int))) -> Int {
  let trees_by_x =
    trees_by_xy
    |> set.fold(dict.new(), fn(trees_by_x, tree) {
      dict.upsert(trees_by_x, tree.0, fn(trees) {
        [tree, ..option.unwrap(trees, [])]
      })
    })

  trees_by_xy
  |> set.to_list
  |> list.map(num_squares_from_top_left_corner(_, trees_by_x, trees_by_xy))
  |> int.sum
}

fn num_squares_from_top_left_corner(
  tree: #(Int, Int),
  trees_by_x: dict.Dict(Int, List(#(Int, Int))),
  trees_by_xy: set.Set(#(Int, Int)),
) -> Int {
  let #(x, y) = tree

  trees_by_x
  |> dict.get(x)
  |> result.unwrap([])
  |> list.count(fn(other_tree) {
    let width = other_tree.1 - y

    width >= 1
    && set.contains(trees_by_xy, #(x + width, y))
    && set.contains(trees_by_xy, #(x + width, y + width))
  })
}

pub fn count_rotated_squares(trees_by_xy: set.Set(#(Int, Int))) -> Int {
  trees_by_xy
  |> set.to_list
  |> list.map(num_rotated_squares_from_top_left_corner(_, trees_by_xy))
  |> int.sum
}

fn num_rotated_squares_from_top_left_corner(
  tree: #(Int, Int),
  trees_by_xy: set.Set(#(Int, Int)),
) -> Int {
  let #(x, y) = tree

  trees_by_xy
  |> set.to_list
  |> list.count(fn(other_tree) {
    let #(dx, dy) = #(other_tree.0 - x, other_tree.1 - y)

    dy >= 1
    && dx <= 0
    && set.contains(trees_by_xy, #(x + dy, y - dx))
    && set.contains(trees_by_xy, #(x + dy + dx, y - dx + dy))
  })
}
