//
//  UIView+Ext.swift
//  Project Refresher
//
//  Created by Joyce on 10/26/25.
//

import UIKit

// NOTE: - This is not being used but can be useful if you want to refactor
extension UIView {
    func addSubviews(_ views: UIView...) {
        views.forEach { addSubview($0) }
    }
}
