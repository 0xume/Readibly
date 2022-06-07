//
//  ImageLoader.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/12/22.
//

import SwiftUI

class ImageLoader: ObservableObject {
    @Published var downloadedData: Data?

    func downloadImage(url: String) {
        guard let imageURL = URL(string: url) else { return }

        URLSession.shared.dataTask(with: imageURL) { data, _, _ in
            guard let data = data else {
                return
            }
            DispatchQueue.main.async {
                self.downloadedData = data
            }
        }.resume()
    }
}
