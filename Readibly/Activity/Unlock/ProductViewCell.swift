//
//  ProductViewCell.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/9/22.
//

import SwiftUI

struct ProductViewCell: View {
    let imageName: String
    let color: Color
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey

    var body: some View {
        HStack {
            Image(systemName: imageName)
                .font(.title)
                .foregroundColor(color)
            VStack(alignment: .leading) {
                Text(title)
                    .bold()
                Text(subtitle)
            }
        }
    }
}
