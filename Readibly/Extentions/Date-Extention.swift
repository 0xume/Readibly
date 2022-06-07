//
//  Date-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/11/22.
//

import Foundation

extension Date {
    static func - (lhs: Date, rhs: Date) -> TimeInterval {
        return floor(abs((rhs.timeIntervalSinceNow - lhs.timeIntervalSinceNow) / 3600))
    }
}
