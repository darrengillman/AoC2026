import Foundation
import AoCTools

struct Day02: AdventDay, Sendable {
  // Your puzzle input, loaded from Sources/Data/day02.txt.
  let data: String
  let puzzleName: String = "--- Day 2: Placeholder! ---"
   let distances: [String: Int]

  init(data: String) {
     var maps = [String: Int]()
    self.data = data
     let wps = "roygbvroygbv".map{$0.asString}
     for index in 0...5 {
        for delta in 1...6 {
           maps[(wps[index] + wps[index+delta])] = delta
        }
     }
     distances = maps
  }

  // Replace this with your solution for the first part of the day's challenge.
  func part1() async throws -> Int {
     var current = "r"
     return data.reduce( 0) { dist, move in
        let step = distances[current+move.asString]!
        current = move.asString
        return dist + step
     }
  }
   
   func part2() async throws -> Int {
      var data = data
      var options: Set<Character> { Set(data) }
      var current = Character("r")
      var distance = 0
      
      while !options.isEmpty {
         let furthest = options
            .map{ current.asString + $0.asString }
            .map { ($0, distances[$0]!)}
            .max(by: {$0.1 < $1.1})!
         distance += furthest.1
         data.remove(at: data.firstIndex(of: furthest.0.last!)!)
         current = furthest.0.last!
      }
      return distance
   }
}

