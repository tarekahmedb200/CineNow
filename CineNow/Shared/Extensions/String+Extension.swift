//
//  String+Extension.swift
//  CineNow
//
//  Created by tarek ahmed on 21/07/2025.
//

import Foundation

extension String {
    
    func toLocalDate() -> Date? {
        // Step 1: Parse UTC string as a Date object (absolute UTC)
        let utcFormatter = DateFormatter()
        utcFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss zzz"
        utcFormatter.locale = Locale(identifier: "en_US_POSIX")
        utcFormatter.timeZone = TimeZone(secondsFromGMT: 0)

        guard let utcDate = utcFormatter.date(from: self) else {
            return nil
        }

        // Step 2: Extract date components in UTC
        let calendar = Calendar.current
        let utcComponents = calendar.dateComponents(in: TimeZone(secondsFromGMT: 0)!, from: utcDate)

        // Step 3: Recreate a Date from those components in the local time zone
        return calendar.date(from: DateComponents(
            calendar: calendar,
            timeZone: TimeZone.current, // Local device time zone
            year: utcComponents.year,
            month: utcComponents.month,
            day: utcComponents.day,
            hour: utcComponents.hour,
            minute: utcComponents.minute,
            second: utcComponents.second
        ))
    }
}
