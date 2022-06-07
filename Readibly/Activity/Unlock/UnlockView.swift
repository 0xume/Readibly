//
//  UnlockView.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/24/22.
//

import SwiftUI

struct UnlockView: View {
    @EnvironmentObject var unlockManager: UnlockManager
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            switch unlockManager.requestState {
            case .loaded(let product):
                ProductView(product: product)
            case .deferred:
                Text("Thank you! Your request is pending approval, but you can carry on using the app in the meantime.")
            case .failed(let error):
                Text("\(error.debugDescription)")
            case .loading:
                ProgressView("Loading…")
            case .purchased:
                Text("Thank you!")
            }
        }.onReceive(unlockManager.$requestState) { value in
            if case .purchased = value {
                dismiss()
            }
        }
    }
}

struct UnlockView_Previews: PreviewProvider {
    static var previews: some View {
        UnlockView()
    }
}
