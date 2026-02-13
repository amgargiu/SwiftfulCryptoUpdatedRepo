//
//  CoinDetailDataService.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/13/26.
//

import Foundation
import Combine

class CoinDetailDataService {
    
//     make @Published of type CustomModel - this data we need passed into VM and View - make OPTIONAL
//     Create a function to get data
//     use networking manager
//     set up and unwrap URL string
//     Use combine SRTDSS (here just DSS after networking manager)
    
    @Published var coinDetails: CoinDetailModel? = nil // @Published makes this a publisher
    
    
    var coinDetailSubscription: AnyCancellable?
    let coin: CoinModel
    
    init(coin: CoinModel) {
        self.coin = coin
        getCoinDetails()
    }
    
    func getCoinDetails() {
        
        
        guard let url = URL(string: "https://api.coingecko.com/api/v3/coins/\(coin.id)?localization=false&tickers=false&market_data=false&community_data=false&developer_data=false&sparkline=false&include_categories_details=false") else { return }
        
        
        coinDetailSubscription = NetworkingManager.download(url: url)
            .decode(type: CoinDetailModel.self, decoder: JSONDecoder())
            .sink(receiveCompletion: NetworkingManager.handleCompletion, receiveValue: { [weak self] returnedCoinDetails in
                self?.coinDetails = returnedCoinDetails
                self?.coinDetailSubscription?.cancel()
            })
    }
    
}
