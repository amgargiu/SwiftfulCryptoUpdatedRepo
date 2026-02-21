//
//  String.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/15/26.
//

import Foundation


extension String {
    
    var removingHTMLOccurrences: String {
        return self.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression, range: nil)
    }
}
