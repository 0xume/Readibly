//
//  AboutCellView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/16/22.
//

import SwiftUI

struct AboutCellView: View {
    var title: String
    var image: String
    var body: some View {
        HStack {
            Image(image)
                .resizable()
                .frame(width: 35, height: 35)

            Text(title)
                .padding(.trailing)
        }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(title)
    }
}

struct AboutCellView_Previews: PreviewProvider {
    static var previews: some View {
        AboutCellView(title: "Twitter", image: "twitter")
    }
}
