//
//  EmailHelper.swift
//  Readibly
//
//  Created by Andrew Ushakov on 3/16/22.
//

import Foundation
import MessageUI

class EmailHelper: NSObject, MFMessageComposeViewControllerDelegate, MFMailComposeViewControllerDelegate {
    public static let shared = EmailHelper()

    func sendEmail(
        subject: String,
        body: String,
        toWhom: String
    ) {
        if !MFMailComposeViewController.canSendMail() {
            print("No mail account found")
            return
        }

            let picker = MFMailComposeViewController()

            picker.setSubject(subject)
            picker.setMessageBody(body, isHTML: true)
            picker.setToRecipients([toWhom])
            picker.mailComposeDelegate = self

            EmailHelper.getRootViewController()?.present(picker, animated: true, completion: nil)
        }

    func messageComposeViewController(
        _ controller: MFMessageComposeViewController,
        didFinishWith result: MessageComposeResult
    ) {
        EmailHelper.getRootViewController()?.dismiss(animated: true, completion: nil)

    }

    static func getRootViewController() -> UIViewController? {
        let allScenes = UIApplication.shared.connectedScenes
        let scene = allScenes.first { $0.activationState == .foregroundActive }

        let window = scene as? UIWindowScene
        return window?.keyWindow?.rootViewController
    }
}
