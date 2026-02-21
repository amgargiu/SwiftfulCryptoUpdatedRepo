//
//  XMarkButton.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/7/26.
//

import SwiftUI

struct XMarkButton: View {
    
    @Environment(\.presentationMode) var presentationMode
//    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Button(action: {
            presentationMode.wrappedValue.dismiss()
        }, label: {
            Image(systemName: "xmark")
                .font(.headline)
        })
    }
}

#Preview {
    XMarkButton()
}
