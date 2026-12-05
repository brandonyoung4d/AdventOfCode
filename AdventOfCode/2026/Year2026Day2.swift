//
//  Year2026Day2.swift
//  AdventOfCode
//
//  Created by Brandon Young on 2026-12-04.
//

import Foundation

extension Year2026 {
    static func day2Part1() {
        let answer = day2Helper(input: puzzleInput)
        print("Y26 D2 P1: \(answer)")
    }

    static func day2Part2() {
        var waypointCounts = [Character: Int]()
        for i in puzzleInput {
            waypointCounts[i, default: 0] += 1
        }

        var program = ""
        for i in waypointsBackwards {
            guard let count = waypointCounts[i] else { continue }
            program += String(repeating: i, count: count)
        }
        print("program: \(program)")

        let answer = day2Helper(input: program)
        print("Y26 D2 P2: \(answer)")
    }

    static func day2Helper(input: String) -> Int {
        var totalDistance = 0
        var currentWaypoint = waypoints.startIndex
        for nextWaypoint in input {
            repeat {
                totalDistance += 1
                currentWaypoint = waypoints.index(after: currentWaypoint)
                if currentWaypoint == waypoints.endIndex {
                    currentWaypoint = waypoints.startIndex
                }
            } while nextWaypoint != waypoints[currentWaypoint]
//            print("waypoint: \(nextWaypoint), distance: \(totalDistance)")
        }

        return totalDistance
    }
}

fileprivate let waypoints = "roygbv"
fileprivate let waypointsBackwards = "rvbgyo"

fileprivate let sampleInput = "roygbvroygbvroygbv"

fileprivate let puzzleInput = "vygyrrvgvggvyogooyvgrygvygyyyygvyyvgogyyrgvrggoyyvgvgvrovvygoyrygroggyvgvoyyorggoygovgygvgygvyrvyrryyvyvgyyorvvyyvrygvvvvyggvggygvovygogyvyvovyoyggvrvgvvggyogvvooyryyggyvyygrgygvgvgryyyyvvvyogrvyyoggyyvvovrvygrvyvgrgrvvovvygrrvogrgggryyvggvyggogyoryvgyyvovvggyvgvyoogygroyvvggyoyvgvoogvgyyygrgyvvrrgoovgyggogryryvgygvyrgvorygyyogggovyyyyvyvgyvgyvygoovgvooryroyygvvvvovgoyyygvyrovrvggovvgooyygovyovgyrgyyvygyovoygvyvggoyrygrygoryrvryvvyrryoygggovvyyvgogyyyovvygvygggyoyyvvryyvyggvrygyvgoyygvvgogvvooyvyyygyvvvvoovvvgrvgvgyvgvygvyyvvvgoyyoygovgvrgygggroygyoooyvrggvoyggyvrvvyryyoyygvyvgroyvyvoyovrvvvvvyygyvvrvyygrvvryvrovvoyoyyooyygggvvrrgygvvvygyoyyyyovggyvyyyvvvryogyygyvggvgoyrggyyyoorvygyvgogyrggggggyroogvgygvgggyyyyrovoygovrrrggggyyvvrvgygyyvvvvvyoggryrogyvrgvygrggrryyrvvogvgggyvvygoryygogovgyyyooyvvyggyrgryogvoyvryggovvvrrrgyggvrrgryyoryvgryoyyvyvvoovygvrgvooygyvyyryvgvvyrvvyygrrrygoryrvgvorvroyrvygggyygyvyyyrygyrvgyoyyyvgvyyvyvgryygvoggyyrygyoryroyyygvgyggovyyvgvvyvygvroyyygggvgvrygrrvrgyogyogvygroyvgy"
