//
//  DetailView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/11/26.
//

import SwiftUI

struct DetailView: View {
    
    
    @StateObject var vm: DetailViewModel
    
    init(coin: CoinModel) {
        print("initalizing detail view for \(coin.name)")
        _vm = StateObject(wrappedValue: DetailViewModel(coin: coin))

    }
    
    
    var body: some View {
        Text("hii")
    }
}

#Preview {
    DetailView(coin: DeveloperPreview.instance.coin)
}
