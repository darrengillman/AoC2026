import Foundation
import AoCTools

struct Day01: AdventDay, Sendable {
   let data: String
   let day = 1
   let puzzleName: String = "--- Day \(day) ---"
   var sorted: [(Int, Int)]
   
   init(data: String) {
      self.data = data
      sorted = data
         .components(separatedBy: .newlines)
         .compactMap{(Int($0))}
         .reduce(into:[Int:Int]()) { dict, val in
            dict[val, default: 0] += 1
         }
         .sorted { $0.value < $1.value }
   }

      // Replace this with your solution for the first part of the day's challenge.
   func part1() async throws -> Int {
      sorted
         .suffix(3)
         .reduce(1){$0*$1.0}
   }
   
   func part2() async throws -> Int {
      sorted
         .prefix(3)
         .reduce(1){$0*$1.0}
   }
   
}
