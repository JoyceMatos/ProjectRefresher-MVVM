//
//  UserInfoVC.swift
//  Project Refresher
//
//  Created by Joyce on 10/13/25.
//

import UIKit

class UserInfoVC: UIViewController {
    
    var username: String!

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissVC))
        navigationItem.rightBarButtonItem = doneButton
        
        print("Username", username)
    }
    
    @objc func dismissVC() {
        dismiss(animated: true)
    }
}
