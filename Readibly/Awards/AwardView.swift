//
//  AwardView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/27/22.
//

import SwiftUI

struct AwardView: View {
    @EnvironmentObject var dataController: DataController
    @State private var selectedAward = Award.example
    @State private var showingAwardDetails = false

    var columns: [GridItem] {
        [GridItem(.adaptive(minimum: 100, maximum: 100))]
    }

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns) {
                ForEach(Award.allAwards) { award in
                    Button {
                        selectedAward = award
                        showingAwardDetails = true
                    } label: {
                        Image(systemName: award.image)
                            .resizable()
                            .scaledToFit()
                            .padding()
                            .frame(width: 100, height: 100)
                            .foregroundColor(color(for: award))
                    }
                }
            }
        }.alert(isPresented: $showingAwardDetails, content: getAwardAlert)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Awards 🎯")
                        .font(Font.custom("AmericanTypewriter", size: 30))
            }
        }
    }
    func color(for award: Award) -> Color {
        dataController.hasEarned(award: award) ? Color(award.color) : Color.secondary.opacity(0.5)
    }
    func getAwardAlert() -> Alert {
        if dataController.hasEarned(award: selectedAward) {
            return Alert(
                title: Text("Unlocked: \(selectedAward.name)"),
                message: Text("\(selectedAward.description)"),
                dismissButton: .default(Text("OK"))
            )
        } else {
            return Alert(
                title: Text("Locked"),
                message: Text("\(selectedAward.description)"),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}

struct AwardView_Previews: PreviewProvider {
    static var previews: some View {
        AwardView()
    }
}
