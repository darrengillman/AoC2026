import Testing

@testable import AdventOfCode

@Suite("Day02 Tests")
struct Day02Tests {
  @Suite("Parser Tests")
  struct ParserTests {
    @Test("Test parser implementation")
    func parseInput() {
      //
    }
  }

  @Suite("Tests on sample inputs")
  struct SolutionsTests {

    @Test("Part1")
    func testPart1() async throws {
       for test in testInput1 {
          let day = Day02(data: test.0)
          let result = try await day.part1()
          #expect(result == test.1)
       }
    }

     @Test("Part2")
     func testPart2() async throws {
        for test in testInput2 {
           let day = Day02(data: test.0)
           let result = try await day.part2()
           #expect(result == test.1)
        }
     }
  }
}

private let testInput1: [(String, Int)] = {
  """
  obbvb 16
  roygbv 11
  vbgyor 30
  vvvvvv 35
  """
      .components(separatedBy: .newlines)
      .map{$0.components(separatedBy: .whitespaces)}
      .map{($0[0], Int($0[1])!)}
}()

private let testInput2: [(String, Int)] = {
  """
  rybryb 32
  vrvbvg 33
  groovyyoyo 55
  roygbvroygbvroygbv 103
  """
      .components(separatedBy: .newlines)
      .map{$0.components(separatedBy: .whitespaces)}
      .map{($0[0], Int($0[1])!)}
}()


