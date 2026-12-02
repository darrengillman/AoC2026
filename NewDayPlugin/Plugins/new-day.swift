import Foundation
import PackagePlugin

/// Creates the solution, test and data files for a new Advent of Code day.
///
/// Run it from anywhere inside the package:
///
///     swift package new-day 2
///
/// Files that already exist are left alone, so running it again for the same day
/// can't overwrite your solution, tests or puzzle input.
@main
struct NewDay: CommandPlugin {
  func performCommand(context: PluginContext, arguments: [String]) async throws {
    guard arguments.count == 1 else {
      throw NewDayError.message("Please provide a single day number such as '1' or '20'")
    }
    guard let dayArgument = arguments.first,
          let dayNumber = Int(dayArgument),
          (1 ... 25).contains(dayNumber)
    else {
      throw NewDayError.message("Please provide a number between 1 and 25 inclusive")
    }

    try writeFiles(day: dayNumber, in: context.package.directoryURL)
  }
}

extension NewDay {
  /// Writes each file that doesn't exist yet, creating folders as needed,
  /// then prints the steps the plugin can't do for you.
  func writeFiles(day dayNumber: Int, in packageDirectory: URL) throws {
    // Two-digit day, such as "02", used in type and file names.
    let day = (dayNumber < 10 ? "0" : "") + String(dayNumber)

    let files: [(path: String, contents: String)] = [
      ("Sources/Day\(day).swift", solution(day, dayNumber: dayNumber)),
      ("Tests/Day\(day)Tests.swift", tests(day)),
      ("Sources/Data/day\(day).txt", ""),
    ]

    let fileManager = FileManager.default
    for file in files {
      let url = packageDirectory.appending(path: file.path)
      if fileManager.fileExists(atPath: url.path(percentEncoded: false)) {
        print("Skipped \(file.path): it already exists.")
        continue
      }
      // Sources/Data isn't in git, so it's missing on a fresh clone.
      try fileManager.createDirectory(
        at: url.deletingLastPathComponent(),
        withIntermediateDirectories: true
      )
      try file.contents.write(to: url, atomically: true, encoding: .utf8)
      print("Created \(file.path)")
    }

    print(
      """

      Next steps:
        - Add Day\(day)() to allChallenges in Sources/AdventOfCode.swift.
        - Paste your puzzle input into Sources/Data/day\(day).txt.
          Running the day while that file is empty stops with an error.
      """
    )
  }
}

extension NewDay {
  /// The solution template. The runner works out the day from the type name.
  func solution(_ number: String, dayNumber: Int) -> String {
    """
    import Foundation

    struct Day\(number): AdventDay, Sendable {
      // Your puzzle input, loaded from Sources/Data/day\(number).txt.
      let data: String
      let puzzleName: String = "--- Day \(dayNumber): Placeholder! ---"

      init(data: String) {
        self.data = data
      }

      // Replace this with your solution for the first part of the day's challenge.
      func part1() async throws -> Int {
        0
      }
    }

    // Add any extra code and types in here to separate it from the required behaviour
    extension Day\(number) {}

    """
  }

  /// The Swift Testing template, with the example tests marked as known issues
  /// until you fill in the sample input and expected answers.
  func tests(_ number: String) -> String {
    """
    import Testing

    @testable import AdventOfCode

    @Suite("Day\(number) Tests")
    struct Day\(number)Tests {
      @Suite("Parser Tests")
      struct ParserTests {
        @Test("Test parser implementation")
        func parseInput() {
          //
        }
      }

      @Suite("Tests on sample inputs")
      struct SolutionsTests {
        let day = Day\(number)(data: testInput)

        @Test("Part1 example")
        func testPart1() async throws {
          await withKnownIssue {
            let result = try await day.part1()
            #expect(result == 10)
          }
        }

        @Test("Part2 example")
        func testPart2() async throws {
          await withKnownIssue {
            let result = try await day.part2()
            #expect(result == 10)
          }
        }
      }
    }

    private let testInput =
      \"\"\"
      \"\"\"

    """
  }
}

enum NewDayError: Error {
  case message(String)
}
