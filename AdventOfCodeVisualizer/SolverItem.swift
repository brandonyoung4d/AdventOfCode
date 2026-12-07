//
//  SolverItem.swift
//  AdventOfCodeVisualizer
//

import Foundation

/// One visualizable solver, e.g. `Year2026.day3Part1()`.
struct SolverItem: Identifiable, Hashable {
    let year: Int
    let day: Int
    let part: Int

    var id: String { name }
    var name: String { "Year\(year).day\(day)Part\(part)()" }

    /// Solvers shown in the sidebar. Add new entries here as they get visualizers.
    static let all: [SolverItem] = [
        SolverItem(year: 2026, day: 1, part: 1),
        SolverItem(year: 2026, day: 1, part: 2),
        SolverItem(year: 2026, day: 2, part: 1),
        SolverItem(year: 2026, day: 2, part: 2),
        SolverItem(year: 2026, day: 3, part: 1),
    ]

    static var years: [Int] {
        Array(Set(all.map(\.year))).sorted(by: >)
    }

    static func items(forYear year: Int) -> [SolverItem] {
        all.filter { $0.year == year }
    }
}
