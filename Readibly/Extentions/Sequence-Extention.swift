//
//  Sequence-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/26/22.
//

import SwiftUI

extension Sequence {
    func sorted<Value>(
        by keypath: KeyPath<Element, Value>,
        using areInIncreasingOrder: (Value, Value) throws -> Bool
    ) rethrows -> [Element] {
        try self.sorted {
            try areInIncreasingOrder($0[keyPath: keypath], $1[keyPath: keypath])
        }
    }
    func sorted<Value: Comparable>(by keypath: KeyPath<Element, Value>) -> [Element] {
        self.sorted(by: keypath, using: <)
    }

    func sorted(by sortDescriptor: NSSortDescriptor) -> [Element] {
        self.sorted {
            sortDescriptor.compare($0, to: $1) == .orderedAscending
        }
    }

    func sorted(by sortDescriptors: [NSSortDescriptor]) -> [Element] {
        self.sorted {
            for descriptor in sortDescriptors {
                switch descriptor.compare($0, to: $1) {
                case .orderedAscending:
                    return true
                case .orderedDescending:
                    return false
                case .orderedSame:
                    continue
                }
            }
            return false
        }
    }

    func sorted(by keyPath: PartialKeyPath<Element>) -> [Element] {
        guard let keyPathString = keyPath._kvcKeyPathString else { return Array(self) }
        let sortDescriptor = NSSortDescriptor(key: keyPathString, ascending: true)
        return self.sorted(by: sortDescriptor)
    }
}
