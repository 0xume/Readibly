//
//  OrganizerViewHeader.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/15/22.
//

import SwiftUI

struct OrganizerViewHeader: View {
    let list: [Book]
    var showFinishedBooks: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(showFinishedBooks ? "Finished" : "To Read")
            ZStack {
                RoundedRectangle(cornerRadius: 5)
                    .frame(width: 20, height: 20)
                Text("\(list.count)")
                    .foregroundColor(.white)
            }

            Spacer()
        }
    }
}
