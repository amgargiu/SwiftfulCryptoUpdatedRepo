//
//  CoinLogoView.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/7/26.
//

import SwiftUI

struct CoinLogoView: View {
    
    let coin: CoinModel

    
    var body: some View {
                
        VStack {
            CoinImageView(coin: coin) // passes in URL to Dataservice downlaod func
                .frame(width: 50, height: 50)
            Text(coin.symbol.uppercased())
                .font(.headline)
                .foregroundStyle(Color(Color.theme.accent))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            Text(coin.name)
                .font(.caption)
                .foregroundStyle(Color.theme.secondaryText)
                .lineLimit(2)
                .minimumScaleFactor(0.5)
                .multilineTextAlignment(.center)
        }
        
        
    }
}

#Preview {
    CoinLogoView(coin: DeveloperPreview.instance.coin)
}
