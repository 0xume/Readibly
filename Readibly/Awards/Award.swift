//
//  Award.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/27/22.
//

import Foundation

struct Award: Decodable, Identifiable {
    var id: String { name }
    let name: String
    let description: String
    let color: String
    let value: Int
    let criterion: String
    let image: String

    static let allAwards = Bundle.main.decode([Award].self, from: "Awards.json")
    static let example = allAwards[0]
}
