//
//  PremiumView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/24/22.
//

import SwiftUI
import StoreKit

struct ProductView: View {
    @EnvironmentObject var unlockManager: UnlockManager
    @Environment(\.colorScheme) var colorScheme
    let product: SKProduct

    var body: some View {
        VStack {
                Image("crown")
                    .resizable()
                    .frame(width: 150, height: 150)
            HStack {
                Text("Readibly")
                Text("Premium")
                    .bold()
            }.font(.largeTitle)
                Text("Get access to all our features")
                    .font(.callout)
                    .bold()
            VStack(alignment: .leading, spacing: 15) {
                ProductViewCell(
                    imageName: "icloud.fill",
                    color: .blue,
                    title: LocalizedStringKey("iCloud support"),
                    subtitle: LocalizedStringKey("Share books between your devices")
                )

                ProductViewCell(
                    imageName: "sparkle",
                    color: .yellow,
                    title: LocalizedStringKey("Gorgeous icons"),
                    subtitle: LocalizedStringKey("Alter icons as you wish!")
                )

                ProductViewCell(
                    imageName: "sun.dust",
                    color: .orange,
                    title: LocalizedStringKey("Modes"),
                    subtitle: LocalizedStringKey("Dark or light? There is a question!")
                )

                ProductViewCell(
                    imageName: "heart.fill",
                    color: .red,
                    title: LocalizedStringKey("Support new updates"),
                    subtitle: LocalizedStringKey("I would appreciate it!")
                )
            }.padding()

            Button {
                unlockManager.buy(product: product)
            } label: {
                Text("Buy for \(product.localizedPrice ?? "")")
                    .foregroundColor(.white)
                    .bold()
                    .frame(width: 300, height: 50)
                    .background(Color("Teal"))
                    .clipShape(Capsule())
            }

            Button("Restore Purchases", action: unlockManager.restore)
                .padding()

            Text("If you bought Premium earlier, tap Restore Purchases to activate it!")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Spacer()
        }
    }
}
