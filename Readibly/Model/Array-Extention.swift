//
//  Array-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/17/22.
//

import SwiftUI

extension Array where Element: Equatable {
    func removeDuplicates() -> [Element] {
        var result = [Element]()

        for value in self {
            if result.contains(value) == false {
                result.append(value)
            }
        }

        return result
    }
}
