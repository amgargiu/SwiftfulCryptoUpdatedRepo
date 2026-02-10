//
//  Double.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation


extension Double {
    
    
    /// converts a Double into a currency w/ 2 decimal places
    /// ```
    /// Convert 1234.56 to $1,234.56
    /// ```
    private var currencyFormatter2: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.locale = .current // <- default value
        formatter.currencyCode = "usd" // <- Change currency
        formatter.currencySymbol = "$" // <- Change symbol
        formatter.minimumFractionDigits = 2 // magic
        formatter.maximumFractionDigits = 2
        return formatter
    }
    
    
    /// converts a Double into a currency as a string w/ 2 Decimal places
    /// ```
    /// Convert 1234.56 to "$1,234.56"
    /// ```
    func asCurrencyWith2Decimals() -> String {
        let number = NSNumber(value: self) // passing in Double - this is double extension - this self should be the current number we are accessing this for
        return currencyFormatter2.string(from: number) ?? "0.00"
    }
    
    
    
    /// converts a Double into a currency w/ 2-6 decimal places
    /// ```
    /// Convert 1234.56 to $1,234.56
    /// ```
    private var currencyFormatter6: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.usesGroupingSeparator = true
        formatter.numberStyle = .currency
        formatter.locale = .current // <- default value
        formatter.currencyCode = "usd" // <- Change currency
        formatter.currencySymbol = "$" // <- Change symbol
        formatter.minimumFractionDigits = 2 // magic
        formatter.maximumFractionDigits = 6
        return formatter
    }
    
    
    /// converts a Double into a currency as a string w/ 2-6 Decimal places
    /// ```
    /// Convert 1234.56 to "$1,234.56"
    /// ```
    func asCurrencyWith6Decimals() -> String {
        let number = NSNumber(value: self) // passing in Double - this is double extension - this self should be the current number we are accessing this for
        return currencyFormatter6.string(from: number) ?? "0.00"
    }
    
    /// Converts a Double into a string representation
    /// ```
    /// Convert 1.22345 to "1.23"
    /// ```
    func asNumberString() -> String {
        return String(format: "%.2f", self)
    }
    
    /// Converts a Double into a string representation w/ percent Symbol
    /// ```
    /// Convert 1.22345 to "1.23%"
    /// ```
    func asPercentString() -> String {
        return asNumberString() + "%"
    }
    
    
    //Converts numbers into readable format w/ abbreviations
    /// Convert a Double to a String with K, M, Bn, Tr abbreviations.
    /// ```
    /// Convert 12 to 12.00
    /// Convert 1234 to 1.23K
    /// Convert 123456 to 123.45K
    /// Convert 12345678 to 12.34M
    /// Convert 1234567890 to 1.23Bn
    /// Convert 123456789012 to 123.45Bn
    /// Convert 12345678901234 to 12.34Tr
    /// ```

    func formattedWithAbbreviations() -> String {
        let num = abs(Double(self))
        let sign = (self < 0) ? "-" : ""
        
        switch num {
        case 1_000_000_000_000...:
            let formatted = num / 1_000_000_000_000
            let stringFormatted = formatted.asNumberString()
            return "\(sign)\(stringFormatted)Tr"
            
        case 1_000_000_000...:
            let formatted = num / 1_000_000_000
            let stringFormatted = formatted.asNumberString()
            return "\(sign)\(stringFormatted)Bn"
            
        case 1_000_000...:
            let formatted = num / 1_000_000
            let stringFormatted = formatted.asNumberString()
            return "\(sign)\(stringFormatted)M"
            
        case 1_000...:
            let formatted = num / 1_000
            let stringFormatted = formatted.asNumberString()
            return "\(sign)\(stringFormatted)K"
            
        case 0...:
            return self.asNumberString()
            
        default:
            return "\(sign)\(self)"
        }
    }

    
    
    
}
