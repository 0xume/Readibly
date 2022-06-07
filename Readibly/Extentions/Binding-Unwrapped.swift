//
//  Binding-Unwrapped.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/29/22.
//

import SwiftUI

extension Binding {
     func toUnwrapped<T>(defaultValue: T) -> Binding<T> where Value == T? {
        Binding<T>(get: { self.wrappedValue ?? defaultValue }, set: { self.wrappedValue = $0 })
    }
}
