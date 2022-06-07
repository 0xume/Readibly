//
//  UIImage-Extention.swift
//  Readibly
//
//  Created by Andrew Ushakov on 5/11/22.
//

import Foundation
import UIKit

extension UIImage {
    func toPngString() -> String? {
        let data = self.pngData()
        return data?.base64EncodedString(options: .endLineWithLineFeed)
    }

    func toJpegString(compressionQuality: CGFloat) -> String? {
        let data = self.jpegData(compressionQuality: compressionQuality)
        return data?.base64EncodedString(options: .endLineWithLineFeed)
    }
}
