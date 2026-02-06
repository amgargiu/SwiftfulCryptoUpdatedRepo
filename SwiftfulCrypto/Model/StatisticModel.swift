//
//  StatisticModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/3/26.
//

import Foundation


struct StatisticModel: Codable, Identifiable {
    
    let id: String = UUID().uuidString
    let title: String
    let value: String
    let percentageChange: Double?
    
    init(title: String, value: String, percentageChange: Double? = nil) {
        self.title = title
        self.value = value
        self.percentageChange = percentageChange
    }
    
    
}
