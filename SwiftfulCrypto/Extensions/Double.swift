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
    
}
