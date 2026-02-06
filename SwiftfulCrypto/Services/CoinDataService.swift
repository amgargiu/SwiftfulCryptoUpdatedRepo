//
//  CoinDataService.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation
import Combine


class CoinDataService {
    
    @Published var allCoins: [CoinModel] = [] // @Published makes this a publisher
    
    
    var coinSubscription: AnyCancellable?
    
    
    init() {
        getCoins()
        
    }
    
    private func getCoins() {
        
        
        guard let url = URL(string: "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&price_change_percentage=24h&include_tokens=top&order=market_cap_desc&per_page=50&page=1&sparkline=true&precision=0") else { return }
        
        
        coinSubscription = NetworkingManager.download(url: url)
            .decode(type: [CoinModel].self, decoder: JSONDecoder())
            .sink(receiveCompletion: NetworkingManager.handleCompletion, receiveValue: { [weak self] returnedCoins in
                self?.allCoins = returnedCoins
                self?.coinSubscription?.cancel()
            })
    }
    
    
}
