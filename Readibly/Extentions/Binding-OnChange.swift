//
//  Binding-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/26/22.
//

import SwiftUI

extension Binding {
    func onChange(_ handler: @escaping () -> Void) -> Binding<Value> {
        Binding {
            self.wrappedValue
        } set: { newValue in
            self.wrappedValue = newValue
            handler()
        }
    }
}
