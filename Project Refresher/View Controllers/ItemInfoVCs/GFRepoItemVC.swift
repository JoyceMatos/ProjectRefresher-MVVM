//
//  GFRepoItemVC.swift
//  Project Refresher
//
//  Created by Joyce on 10/21/25.
//

import UIKit

protocol GFRepoItemVCDelegate: AnyObject {
    func didTapGitHubProfile(for user: User)
}

class GFRepoItemVC: GFItemInfoVC {
    weak var delegate: GFRepoItemVCDelegate!

    override func viewDidLoad() {
        super.viewDidLoad()

        configureItems()
    }
    
    // MARK: - Configuration Methods
    private func configureItems() {
        itemInfoViewOne.set(itemInfoType: .repo, with: user.publicRepos)
        itemInfoViewTwo.set(itemInfoType: .gists, with: user.publicGists)
        
        actionButton.set(color: .systemPurple, title: "Github Profile", systemImageName: "person")
    }
    
    // MARK: - Action Methods
    override func actionButtonTapped() {
        delegate.didTapGitHubProfile(for: user)
    }
}
