//
//  Date.swift
//  Project Refresher
//
//  Created by Joyce on 10/21/25.
//

import Foundation

extension Date {
    func convertToMonthYearFormat() -> String {
        return formatted(.dateTime.month().year())
    }
}
