//
//  Date+dateFormat.swift
//  FlexibleCalender
//
//  Created by Heshan Yodagama on 10/22/20.
//

import Foundation

extension Date {
    public var day: String {
        let formatter = DateFormatter()
        formatter.locale = .current
        formatter.dateFormat = "dd"
        return formatter.string(from: self)
    }
    
    public static func getDate(from dateString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy MM dd"
        return formatter.date(from: dateString)
    }
    
    public func getMonth() -> String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM" // 指定日期格式

        //let dateString = dateFormatter.string(from: self) // 将 Date 转换为 String
        return  dateFormatter.string(from: self)
    }
    
    public func getOnlyMonth() -> String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM" // 指定日期格式

        //let dateString = dateFormatter.string(from: self) // 将 Date 转换为 String
        return  dateFormatter.string(from: self)
    }
    
    public func getMonthDay() -> String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy MM dd" // 指定日期格式

        //let dateString = dateFormatter.string(from: self) // 将 Date 转换为 String
        return  dateFormatter.string(from: self)
    }
}
