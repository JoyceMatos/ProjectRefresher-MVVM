//
//  UITableViewController+Ext.swift
//  Project Refresher
//
//  Created by Joyce on 10/26/25.
//

import UIKit

extension UITableView {
    // NOTE: - Not being used but nice to have if needed
    func reloadDataOnMainThread() {
        DispatchQueue.main.async {
            self.reloadData()
        }
    }
    
    func removeExcessCells() {
        tableFooterView = UITableViewCell(frame: .zero)
    }
}
