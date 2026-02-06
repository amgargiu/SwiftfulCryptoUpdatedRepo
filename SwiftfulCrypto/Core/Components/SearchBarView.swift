//
//  SearchBarView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/3/26.
//

import SwiftUI

struct SearchBarView: View {
    
    @Binding var searchText: String
    
    var body: some View {
        
        
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(
                    searchText.isEmpty ?
                    Color.theme.secondaryText : Color.theme.accent
                )
            
            TextField("type coin name or ticker", text: $searchText)
                .foregroundStyle(Color.theme.accent)
                .autocorrectionDisabled()
            
            // He made below an overlay w/ alignment on the text field
            Image(systemName: "xmark.circle")
                .foregroundStyle(
                    searchText.isEmpty ?
                    Color.theme.accent.opacity(0) : Color.theme.accent
                )
                .frame(width: 50)
                .onTapGesture {
                    UIApplication.shared.endEditing()
                    searchText = ""
                }
        }
        .padding()
        .background(
            Capsule().fill(Color.theme.background)
        )
        .shadow(color: Color.theme.accent.opacity(0.2), radius: 10)
        .padding()
        
        
    }
}

#Preview {
    SearchBarView(searchText: .constant("fff"))
}
