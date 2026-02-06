//
//  UIApplication.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/3/26.
//

import Foundation
import SwiftUI


extension UIApplication {
    
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
