import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/pair
import gleam/result
import gleam/string

pub fn solve(input) -> Result(Nil, String) {
  use ids <- result.try(
    input
    |> string.trim
    |> string.split("\n")
    |> list.try_map(int.parse)
    |> result.replace_error("Couldn't parse int"),
  )

  let sorted_ids =
    list.fold(ids, dict.new(), fn(freq_dist, id) {
      dict.upsert(freq_dist, id, fn(count) { option.unwrap(count, 0) + 1 })
    })
    |> dict.to_list
    |> list.sort(by: fn(a, b) { int.compare(a.1, b.1) })
    |> list.map(pair.first)

  let most_common =
    sorted_ids
    |> list.reverse
    |> list.take(3)
  let least_common = sorted_ids |> list.take(3)

  io.println("Part 1: " <> int.to_string(most_common |> product))
  io.println("Part 2: " <> int.to_string(least_common |> product))

  Ok(Nil)
}

fn product(ints: List(Int)) -> Int {
  list.fold(ints, 1, fn(a, b) { a * b })
}
