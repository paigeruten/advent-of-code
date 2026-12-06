import gleam/list
import gleeunit
import internal/day2

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn find_distance_test() {
  let input = "obbvb"
  let program = day2.parse_input(input)
  let distance = day2.find_distance(program)

  assert distance == 16
}

pub fn find_max_distance_test() {
  [
    #("rybryb", 32),
    #("vrvbvg", 33),
    #("groovyyoyo", 55),
    #("roygbvroygbvroygbv", 103),
  ]
  |> list.each(fn(example) {
    let program = day2.parse_input(example.0)
    let expected = example.1
    assert day2.find_max_distance(program) == expected
      as { "example '" <> example.0 <> "'" }
  })
}
