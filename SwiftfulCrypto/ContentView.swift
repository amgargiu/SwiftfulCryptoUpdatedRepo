//
//  ContentView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/30/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            
            Color.theme.background
            
            VStack (spacing: 40) {
                
                Text("Accent color")
                    .foregroundStyle(Color.theme.accent)
                
                Text("Secondary Text Color")
                    .foregroundStyle(Color.theme.secondaryText)
                
                Text("Red Color")
                    .foregroundStyle(Color.theme.red)
                
                
                Text("Green Color"  )
                    .foregroundColor(Color.theme.green)
                
                
            }
            
        }
    }
}

#Preview {
    ContentView()
}
