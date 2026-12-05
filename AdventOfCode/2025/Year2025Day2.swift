//
//  Year2025Day2.swift
//  AdventOfCode
//
//  Created by Brandon Young on 2025-12-02.
//

import Foundation

extension Year2025 {
    static func day2() -> Int {
        var answer = 0
        var invalidIds = [Int]()
        let ranges = convertRanges()
        for range in ranges {
            for number in range {
                let string = String(number)
                if isInvalid(string) {
                    answer += number
                    invalidIds.append(number)
                }
            }
        }

        return answer
    }
}

extension Year2025 {
    static func isInvalid(_ string: String) -> Bool {
        guard string.count > 1 else { return false }

        for stringSplitCount in 2...string.count {
            guard string.count % stringSplitCount == 0 else { continue }
            let repeatLength = string.count / stringSplitCount
            let repeatString = string.prefix(repeatLength)
            var index = string.index(string.startIndex, offsetBy: repeatLength)
            for _ in 1..<stringSplitCount {
                let endIndex = string.index(index, offsetBy: repeatLength)
                if string[index..<endIndex] != repeatString {
                    break
                }
                index = endIndex
            }
            if index == string.endIndex {
                return true
            }
        }

        return false
    }
}

extension Year2025 {
    static func convertRanges() -> [ClosedRange<Int>] {
        var result: [ClosedRange<Int>] = []
        let ranges = day2Input.components(separatedBy: ",")
        for i in ranges {
            let temp = i.split(separator: "-")
            let lowerBound = Int(temp[0])!
            let upperBound = Int(temp[1])!
            result += [lowerBound...upperBound]
        }
        return result
    }
}

let day2Sample = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124"
let day2Input = "61-71,12004923-12218173,907895-1086340,61083-74975,7676687127-7676868552,3328-4003,48-59,3826934-3859467,178-235,75491066-75643554,92-115,1487-1860,483139-586979,553489051-553589200,645895-722188,47720238-47818286,152157-192571,9797877401-9798014942,9326-11828,879837-904029,4347588-4499393,17-30,1-16,109218-145341,45794-60133,491-643,2155-2882,7576546102-7576769724,4104-5014,34-46,67594702-67751934,8541532888-8541668837,72-87,346340-480731,3358258808-3358456067,78265-98021,7969-9161,19293-27371,5143721-5316417,5641-7190,28793-36935,3232255123-3232366239,706-847,204915-242531,851-1135,790317-858666"
