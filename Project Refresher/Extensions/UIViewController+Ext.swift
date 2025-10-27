//
//  UIViewController+Ext.swift
//  Project Refresher
//
//  Created by Joyce on 9/26/25.
//

import UIKit
import SafariServices

extension UIViewController {
    /// [DEPRACTED] - This is for unstructured concurrency
//    func presentGFAlertOnMainThread(title: String, message: String, buttonTitle: String) {
//        // Don't need to do [weak self] in this closure
//        DispatchQueue.main.async {
//            let alertVC = GFAlertVC(alertTitle: title, message: message, buttonTitle: buttonTitle)
//            alertVC.modalPresentationStyle = .overFullScreen
//            alertVC.modalTransitionStyle = .crossDissolve
//            
//            self.present(alertVC, animated: true)
//        }
//    }
    
    func presentGFAlert(title: String, message: String, buttonTitle: String) {
        let alertVC = GFAlertVC(alertTitle: title, message: message, buttonTitle: buttonTitle)
        alertVC.modalPresentationStyle = .overFullScreen
        alertVC.modalTransitionStyle = .crossDissolve
        
        present(alertVC, animated: true)
    }
    
    func presentDefaultError() {
        let alertVC = UIAlertController(title: "Something went wrong", message: "We were unable to complete your request at this time. Please try again.", preferredStyle: .alert)
        alertVC.addAction(UIAlertAction(title: "OK", style: .default))
        present(alertVC, animated: true)
    }
    
    func presentSafariVC(with url: URL) {
        let safariVC = SFSafariViewController(url: url)
        safariVC.preferredBarTintColor = .systemGreen
        present(safariVC, animated: true)
    }
}
