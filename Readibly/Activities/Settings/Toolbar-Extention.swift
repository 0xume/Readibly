//
//  Toolbar-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/20/22.
//

import Foundation
import SwiftUI

extension ToolbarItem {
    var toolbarView: some ToolbarItemPlacement {
        ToolbarItem(placement: .principal) {
                Text("Icon 🌄")
                    .font(Font.custom("AmericanTypewriter", size: 30))
        }
    }
}
