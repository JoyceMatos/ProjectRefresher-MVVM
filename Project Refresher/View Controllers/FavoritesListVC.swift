//
//  FavoritesVC.swift
//  Project Refresher
//
//  Created by Joyce on 8/22/25.
//

import UIKit

class FavoritesListVC: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // System colors automatically adapts to dark/light mode
        view.backgroundColor = .systemBlue
        
        PersistenceManager.retrieveFavorites { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let favorites):
                print(favorites)
            case .failure(let error):
                break
            }
        }
    }
}
