//
//  PreventableScrollView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/29/22.
//

import SwiftUI

struct PreventableScrollView<Content>: View where Content: View {
    var canScroll: Bool
    var content: () -> Content

    var body: some View {
        if canScroll {
            ScrollView(.horizontal, showsIndicators: false, content: content)
                .padding(.leading)
        } else {
            content()
        }
    }
}
