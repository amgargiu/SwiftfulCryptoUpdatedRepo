//
//  HomeViewModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation
import Combine


class HomeViewModel: ObservableObject {
    
    
    @Published var statistics: [StatisticModel] = [
        StatisticModel(title: "Title 1", value: "Value 1"),
        StatisticModel(title: "Title 2", value: "Value 2", percentageChange: 1),
        StatisticModel(title: "Title 3", value: "Value 3"),
        StatisticModel(title: "Title 4", value: "Value 4", percentageChange: -3),
    ]
    
    @Published var allCoins: [CoinModel] = []
    @Published var portfolioCoin : [CoinModel] = []
    
    @Published var searchText: String = ""
    
    
    private let coinDataService = CoinDataService()
    private let marketDataService = MarketDataService()
    private var cancellables = Set<AnyCancellable>()
    
    
    init() {
        addSubscriber()
    }
    
    
    func addSubscriber() {
        
        // Original Subscription for allCoins data
        /*
         dataService.$allCoins
             .sink { [weak self] returnedCoins in
                 self?.allCoins = returnedCoins
             }
             .store(in: &cancellables)
         */
  
        
        // updates all coins list
        
        $searchText // subscrve to search text - combine w/ subbing to allcoins - need for editing filter
            .combineLatest(coinDataService.$allCoins)
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
        // returns from publishers are the text and the [CoinModel] array - extracted these output as function inputs
            .map(filterArray)
            .sink { [weak self] returnedCoinsArray in
                self?.allCoins = returnedCoinsArray
            }
            .store(in: &cancellables)
        
        marketDataService.$marketData //here  get  output of MarketDataModel - but want to ultimatley link/convert what we have to Statistics Array [StatisticModel]
            //map what e got to spit out a [StatisticModel] somehow
        
    }
    
    
    private func filterArray(searchText: String, allCoinsArray: [CoinModel]) -> [CoinModel] {
        guard !searchText.isEmpty else {
            return allCoinsArray
        }
        //case sensitive
        let lowercaseText = searchText.lowercased()
        let queryArray = allCoinsArray.filter { coin in
            coin.name.lowercased().contains(lowercaseText) || coin.symbol.lowercased().contains(lowercaseText) || coin.id.lowercased().contains(lowercaseText)
        }
        // here return an array that is filtered
        return queryArray
    }
    
    
}
