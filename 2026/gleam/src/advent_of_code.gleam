import argv
import gleam/int
import gleam/io
import gleam/result
import gleave
import internal/day1
import internal/day2
import internal/day3
import simplifile

pub fn main() -> Nil {
  case run() {
    Ok(Nil) -> Nil
    Error("") -> exit_with_usage()
    Error(message) -> {
      io.println_error("Error: " <> message)
      exit_with_usage()
    }
  }
}

fn run() -> Result(Nil, String) {
  case argv.load().arguments {
    [day, path] -> {
      use day <- result.try(
        int.parse(day) |> result.replace_error("Day must be an integer"),
      )
      use input <- result.try(
        simplifile.read(from: path)
        |> result.map_error(simplifile.describe_error),
      )

      case day {
        1 -> day1.solve(input)
        2 -> day2.solve(input)
        3 -> day3.solve(input)
        _ -> Error("Day doesn't exist")
      }
    }
    _ -> Error("")
  }
}

fn exit_with_usage() -> Nil {
  io.println_error("Usage: advent_of_code <day> <input>")
  gleave.exit(1)
}
