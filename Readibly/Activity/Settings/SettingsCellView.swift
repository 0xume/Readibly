//
//  SettingsCellView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/14/22.
//

import SwiftUI

struct SettingsCellView: View {
    var imageName: String
    var text: LocalizedStringKey
    var color: Color

    var body: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 35, height: 35)
                    .foregroundColor(color)
                Image(systemName: imageName)
                    .font(.title2)
                    .foregroundColor(.white)
            }
            Text(text)
        }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(text)
    }
}

struct SettingsCellView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsCellView(imageName: "info", text: "About", color: .blue)
    }
}
