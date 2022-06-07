//
//  BarCodeScanner.swift
//  Readibly
//
//  Created by Andrew Ushakov on 2/11/22.
//

import SwiftUI
import UIKit
import AVFoundation

struct BarCodeScanner: UIViewControllerRepresentable {
    @EnvironmentObject var dataController: DataController
    @FetchRequest(entity: Book.entity(), sortDescriptors: []) var books: FetchedResults<Book>

    @State private var bookNotFound = false
    @Environment(\.dismiss) private var dismiss

    var finished: Bool

    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {

    }

    func makeCoordinator() -> Coordinator {
        return Coordinator(self)
    }

    func makeUIViewController(context: Context) -> UIViewController {
        let vc = UIViewController()  // swiftlint:disable:this identifier_name
        vc.view.backgroundColor = UIColor.black

        context.coordinator.captureSession = AVCaptureSession()

        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video) else { fatalError() }
        let videoInput: AVCaptureDeviceInput
        videoInput = try! AVCaptureDeviceInput(device: videoCaptureDevice) // swiftlint:disable:this force_try

        if context.coordinator.captureSession.canAddInput(videoInput) {
            context.coordinator.captureSession.addInput(videoInput)
        } else {
            print("Couldn't add input to capture session.")
        }

        let metaDataOutput = AVCaptureMetadataOutput()

        if context.coordinator.captureSession.canAddOutput(metaDataOutput) {
            context.coordinator.captureSession.addOutput(metaDataOutput)

            metaDataOutput.setMetadataObjectsDelegate(context.coordinator, queue: DispatchQueue.main)
            metaDataOutput.metadataObjectTypes = [.ean8, .ean13, .pdf417]

        } else {
            print("Output problem!")
        }

            context.coordinator.previewLayer = AVCaptureVideoPreviewLayer(session: context.coordinator.captureSession)
            context.coordinator.previewLayer.frame = vc.view.layer.bounds
            context.coordinator.previewLayer.videoGravity = .resizeAspectFill
            vc.view.layer.addSublayer(context.coordinator.previewLayer)
            context.coordinator.captureSession.startRunning()

            return vc
    }

    class Coordinator: NSObject, AVCaptureMetadataOutputObjectsDelegate {
        var parent: BarCodeScanner
        var captureSession: AVCaptureSession!
        var previewLayer: AVCaptureVideoPreviewLayer!

            init(_ parent: BarCodeScanner) {
                self.parent = parent
            }

            func metadataOutput(
                _ output: AVCaptureMetadataOutput,
                didOutput metadataObjects: [AVMetadataObject],
                from connection: AVCaptureConnection
            ) {
                if let metadataObject = metadataObjects.first {
                    guard let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject else { return }
                    guard let stringValue = readableObject.stringValue else { return }
                    AudioServicesPlaySystemSound(SystemSoundID(kSystemSoundID_Vibrate))

                    found(code: stringValue)
                    captureSession.stopRunning()
                    self.parent.dismiss()
                }
            }

        func found(code: String) {
            CodeSearchManager().getBookInto(isbn: code) { scannedBook in
                for book in self.parent.books {
                    if book.title == scannedBook.items[0].volumeInfo.title
                        &&
                        book.authors == scannedBook.items[0].volumeInfo.authors as NSObject? {
                        self.alert(title: "Duplicate", message: "You already have this book!")

                        return
                    }
                }
                DispatchQueue.main.async {
                    let book = Book(context: self.parent.dataController.container.viewContext)
                    book.title = scannedBook.items[0].volumeInfo.title
                    book.subtitle =  scannedBook.items[0].volumeInfo.subtitle
                    book.publisher =  scannedBook.items[0].volumeInfo.publisher
                    book.authors = NSArray(array: scannedBook.items[0].volumeInfo.authors ?? [])
                    book.imageLinks = NSDictionary(dictionary: scannedBook.items[0].volumeInfo.imageLinks ?? [:])
                    book.publishedDate =  scannedBook.items[0].volumeInfo.publishedDate
                    book.pageCount = Int16(scannedBook.items[0].volumeInfo.pageCount ?? 0)
                    book.averageRating = scannedBook.items[0].volumeInfo.averageRating ?? 0
                    book.language =  scannedBook.items[0].volumeInfo.language
                    if self.parent.finished {
                        book.finished = true
                    } else {
                        book.finished = false
                    }
                    book.account =  scannedBook.items[0].volumeInfo.description
                    book.creationDate = Date()

                    self.parent.dataController.save()
                }
            } errorFunction: {
                self.alert(title: "Not found", message: "We didn't find this book!")
            }
        }
        func alert(title: String, message: String) {
            let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alertController.addAction(UIAlertAction(title: "OK", style: .default))

            let viewController = UIApplication.shared.windows.first!.rootViewController!
            viewController.present(alertController, animated: true, completion: nil)
        }
    }
}
