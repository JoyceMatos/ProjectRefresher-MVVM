//
//  GFImageView.swift
//  Project Refresher
//
//  Created by Joyce on 9/28/25.
//

import UIKit

class GFAvatarImageView: UIImageView {
    let cache = NetworkManager.shared.cache
    let placeholderImage = Images.placeholder
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        layer.cornerRadius = 10
        clipsToBounds = true
        image = placeholderImage
        contentMode = .scaleAspectFit
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    func downloadImage(fromURLString url: String) {
        Task {
            image = try await NetworkManager.shared.downloadImage(from: url) ?? placeholderImage
        }
        /// [Deprecated] - In favor of structued concurrency
//        NetworkManager.shared.downloadImage(from: url) { [weak self] image in
//            guard let self = self else { return }
//            
//            DispatchQueue.main.async {
//                self.image = image
//            }
//        }
    }
}
