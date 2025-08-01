//
//  DateFormat.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation


enum DateFormatStyle: String {
    
    // MARK: - Date Only
    
    /// Format: 2025-07-20
    case yyyyMMdd = "yyyy-MM-dd"
    
    /// Format: 20-07-2025
    case ddMMyyyy = "dd-MM-yyyy"
    
    /// Format: 07-20-2025
    case MMddyyyy = "MM-dd-yyyy"
    
    /// Format: 2025/07/20
    case yyyyMMddSlash = "yyyy/MM/dd"
    
    /// Format: 20/07/2025
    case ddMMyyyySlash = "dd/MM/yyyy"
    
    
    // MARK: - Time Only
    
    /// Format: 19:43:12 (24-hour)
    case HHmmss = "HH:mm:ss"
    
    /// Format: 7:43 PM
    case hmmA = "h:mm a"
    
    /// Format: 19:43
    case HHmm = "HH:mm"
    
    /// Format: 7:43:12 PM
    case hmmssa = "h:mm:ss a"
    
    
    // MARK: - Date + Time (24-hour)
    
    /// Format: 2025-07-20 19:43:12
    case yyyyMMdd_HHmmss = "yyyy-MM-dd HH:mm:ss"
    
    /// Format: 2025-07-20T19:43:12
    case yyyyMMddTHHmmss = "yyyy-MM-dd'T'HH:mm:ss"
    
    /// Format: 2025-07-20 19:43
    case yyyyMMdd_HHmm = "yyyy-MM-dd HH:mm"
    
    
    // MARK: - Date + Time (12-hour)
    
    /// Format: 20-07-2025 7:43 PM
    case ddMMyyyy_hmma = "dd-MM-yyyy h:mm a"
    
    /// Format: 07-20-2025 7:43 PM
    case MMddyyyy_hmma = "MM-dd-yyyy h:mm a"
    
    /// Format: 2025-07-20 7:43 PM
    case yyyyMMdd_hmma = "yyyy-MM-dd h:mm a"
    
    
    // MARK: - ISO Formats
    
    /// Format: 2025-07-20T19:43:12+0000 (ISO 8601 Full)
    case iso8601Full = "yyyy-MM-dd'T'HH:mm:ssZ"
    
    /// Format: 2025-07-20T19:43+0000 (ISO 8601 Short)
    case iso8601Short = "yyyy-MM-dd'T'HH:mmZ"
    
    
    // MARK: - Readable Formats
    
    /// Format: Sunday, July 20, 2025
    case fullDate = "EEEE, MMMM d, yyyy"
    
    /// Format: Jul 20, 2025
    case shortDate = "MMM d, yyyy"
    
    /// Format: July 20
    case monthDay = "MMMM d"
    
    /// Format: Sunday, 7:43 PM
    case weekdayTime = "EEEE, h:mm a"
    
    // MARK: - Custom
    
    /// Format: 20250720194312 (good for filenames or timestamps)
    case timestamp = "yyyyMMddHHmmss"
    
}


