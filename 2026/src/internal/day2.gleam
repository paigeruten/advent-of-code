import gleam/dict
import gleam/function
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/string

pub fn solve(input: String) -> Result(Nil, String) {
  let program = parse_input(input)

  io.println("Part 1: " <> int.to_string(find_distance(program)))
  io.println("Part 2: " <> int.to_string(find_max_distance(program)))

  Ok(Nil)
}

pub fn parse_input(input: String) -> List(Int) {
  input
  |> string.trim
  |> string.split("")
  |> list.filter_map(fn(waypoint) {
    case waypoint {
      "r" -> Ok(0)
      "o" -> Ok(1)
      "y" -> Ok(2)
      "g" -> Ok(3)
      "b" -> Ok(4)
      "v" -> Ok(5)
      _ -> Error(Nil)
    }
  })
}

pub fn find_distance(program: List(Int)) -> Int {
  [0, ..program]
  |> list.window_by_2
  |> list.map(fn(pair) {
    case pair.0 < pair.1 {
      True -> pair.1 - pair.0
      False -> pair.1 - pair.0 + 6
    }
  })
  |> int.sum
}

pub fn find_max_distance(program: List(Int)) -> Int {
  let counts =
    list.group(program, function.identity)
    |> dict.map_values(fn(_, v) { list.length(v) })

  let #(max_distance, _) =
    [0, 5, 4, 3, 2, 1]
    |> list.fold(#(0, 6), fn(state, idx) {
      let #(distance, gap) = state
      case dict.get(counts, idx) |> result.unwrap(0) {
        0 -> #(distance, gap - 1)
        count -> #(distance + gap + { count - 1 } * 6, 5)
      }
    })

  max_distance
}
