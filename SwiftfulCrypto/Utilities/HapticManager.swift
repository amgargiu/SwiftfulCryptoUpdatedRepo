//
//  HapticManager.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/8/26.
//

import Foundation
import SwiftUI


class HapticManager {
    
    
    static private let generator = UINotificationFeedbackGenerator()
    
    static func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        generator.notificationOccurred(type)
    }    
    
}
