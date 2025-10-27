//
//  GFFollowerItemVC.swift
//  Project Refresher
//
//  Created by Joyce on 10/21/25.
//

import UIKit

protocol GFFollowerItemVCDelegate: AnyObject {
    func didTapGetFollowers(for user: User)
}

class GFFollowerItemVC: GFItemInfoVC {
    weak var delegate: GFFollowerItemVCDelegate!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        configureItems()
    }
    
    // MARK: - Configuartion Methods
    private func configureItems() {
        itemInfoViewOne.set(itemInfoType: .followers, with: user.followers)
        itemInfoViewTwo.set(itemInfoType: .following, with: user.following)
        
        actionButton.set(backgroundColor: .systemGreen, title: "Git Followers")
    }
    
    // MARK: - Action Methods
    override func actionButtonTapped() {
        delegate.didTapGetFollowers(for: user)
    }
}
