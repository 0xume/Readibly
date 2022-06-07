//
//  SKProduct-LocalizedPrice.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/24/22.
//

import Foundation
import StoreKit

extension SKProduct {
    var localizedPrice: String? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = priceLocale
        return formatter.string(from: price)
    }
}
