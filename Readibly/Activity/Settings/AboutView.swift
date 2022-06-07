//
//  AboutView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/15/22.
//

import SwiftUI
import StoreKit

struct AboutView: View {
    var body: some View {
        List {
            // swiftlint:disable:next line_length
            Text("Hello, my name is Andrei and I am an individual iOS developer who created Readibly. I hope you like this app. So, I would appriciate if you rate it! Besides, it's my second big project 🖖")

            Text("")

            Link(destination:
                    URL(
                        string: "https://www.instagram.com/invites/contact/?i=1fydsgaetntop&utm_content=2fafsc8"
                    )!
            ) {
                AboutCellView(title: "Instagram", image: "instagram")
            }

            Link(destination: URL(string: "https://mobile.twitter.com/orangelanterns")!) {
                AboutCellView(title: "Twitter", image: "twitter")
            }

            AboutCellView(title: "Contact me", image: "mail")
                .onTapGesture {
                    EmailHelper.shared.sendEmail(subject: "", body: "", toWhom: "americancatty@gmail.com")
                }

            AboutCellView(title: "Rate Readibly", image: "star")
                .onTapGesture {
                    if let scene = UIApplication.shared.connectedScenes.first(
                        where: {
                            $0.activationState == .foregroundActive
                        }
                    ) as? UIWindowScene {
                        SKStoreReviewController.requestReview(in: scene)
                }
            }
        }
        .listStyle(.plain)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("About 😲")
                    .font(Font.custom("AmericanTypewriter", size: 30))
            }
        }
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
