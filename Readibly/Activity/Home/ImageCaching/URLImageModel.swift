//
//  URLImageModel.swift
//  Readibly
//
//  Created by Andrew Ushakov on 4/13/22.
//

import SwiftUI

struct URLImageView: View {
    @ObservedObject var imageModel: URLImageModel

    init(urlString: String?) {
        imageModel = URLImageModel(urlString: urlString)
    }

    var body: some View {
        Image(uiImage: imageModel.image ?? URLImageView.defaultImage!)
            .resizable()
            .scaledToFit()
    }

    static var defaultImage = UIImage(named: "No photo")
}

class URLImageModel: ObservableObject {
    var imageCache = ImageCache.getImageCache()

    @Published var image: UIImage?
    var urlString: String?

    init(urlString: String?) {
        self.urlString = urlString
        loadImage()
    }

    func loadImage() {
        if loadImageFromCache() {
            return
        }
        loadImageFromURL()
    }

    func loadImageFromURL() {
        guard let urlString = urlString else {
            return
        }

        let url = URL(string: urlString)!
        let task = URLSession.shared.dataTask(with: url, completionHandler: getImageFromResponse(data:response:error:))
        task.resume()
    }

    func loadImageFromCache() -> Bool {
        guard let urlString = urlString else {
            return false
        }

        guard let cacheImage = imageCache.get(forKey: urlString) else {
            return false
        }

        image = cacheImage
        return true
    }

    func getImageFromResponse(data: Data?, response: URLResponse?, error: Error?) {
        guard error == nil else {
            print("Error: \(error!)")
            return
        }
        guard let data = data else {
            print("No data found")
            return
        }

        DispatchQueue.main.async {
            guard let loadedImage = UIImage(data: data) else {
                return
            }
            self.imageCache.set(forKey: self.urlString!, image: loadedImage)
            self.image = loadedImage
        }
    }
}
