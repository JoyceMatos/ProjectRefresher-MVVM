//
//  String+Ext.swift
//  Project Refresher
//
//  Created by Joyce on 10/21/25.
//

import Foundation

// NOTE: - This file is not being used anywhere since our date's decoding stratefy is iso8601. Just nice to have for future projects if needed.
extension String {
    func convertToDate() -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = .current
        
        return dateFormatter.date(from: self)
    }
    
    func convertToDateDisplayFormat() -> String {
        guard let date = self.convertToDate() else {
            return ""
        }
        
        return date.convertToMonthYearFormat()
    }
}
