//
//  HomeViewModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation
import Combine


class HomeViewModel: ObservableObject {
    
    
    @Published var statistics: [StatisticModel] = []
    
    @Published var allCoins: [CoinModel] = []
    @Published var portfolioCoins : [CoinModel] = []
    
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var sortOption: SortOption = .holdings
    
    
    private let coinDataService = CoinDataService()
    private let marketDataService = MarketDataService()
    private let portfolioDataService = PortfolioDataService()
    private var cancellables = Set<AnyCancellable>()
    
    enum SortOption {
        case rank, rankReversed, holdings, holdingsReversed, price, priceReversed
    }
    
    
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
            .combineLatest(coinDataService.$allCoins, $sortOption) // subscribing to 2 more publishers
            .debounce(for: .seconds(0.5), scheduler: DispatchQueue.main)
        // returns from publishers are the text and the [CoinModel] array - extracted these output as function inputs (also sort option)
            .map(filterAndSortCoins)
            .sink { [weak self] returnedCoinsArray in
                self?.allCoins = returnedCoinsArray
            }
            .store(in: &cancellables)
        
        // updates the portfolioCoins
        $allCoins // [CoinModel]
            .combineLatest(portfolioDataService.$savedEntities) // [Portfolio Entity]
            .map(mapAllCoinsToPortfolioCoins) // return is CoinModel filtered [CoinModel] for portfolioCoins to use
            .sink(receiveValue: { [weak self] returnedCoins in
                guard let self = self else { return }
                self.portfolioCoins = sortPortfolioCoinsIfNeeded(coins: returnedCoins)
            })
            .store(in: &cancellables)
        
        
        // Updates market data
        marketDataService.$marketData //here  get  output of MarketDataModel - we want Statistics Array [StatisticModel]
            .combineLatest($portfolioCoins) // for 4th stat in header (portfolio value)
            .map(mapGlobalMarketData)
            .sink(receiveValue: { [weak self] stats in
                self?.statistics = stats
                self?.isLoading = false
            })
            .store(in: &cancellables)
        
    }
    
    
    func updatePortfolio(coin: CoinModel, amount: Double) {
        portfolioDataService.updatePortfolio(coin: coin, amount: amount)
    }
    
    func reloadData() { // want to reload data for coin and also market data
        // just need to call getData() funcs from service datat files- change to public (were private) so can call it from here (VM)
        isLoading = true
        coinDataService.getCoins() // Coin data
        marketDataService.getData() // Market data
        HapticManager.notification(type: .success)
        
    }
    
    // .map for first sub
    private func filterAndSortCoins(searchText: String, allCoinsArray: [CoinModel], sort: SortOption) -> [CoinModel] {
        var updatedCoins = filterCoins(searchText: searchText, allCoinsArray: allCoinsArray)
        // Sort
        sortCoins(sort: sort, coins: &updatedCoins)
        return updatedCoins
    }
    
    
    private func sortCoins(sort: SortOption, coins: inout [CoinModel]) {
        switch sort {
        case .rank, .holdings:
            coins.sort(by:{$0.rank < $1.rank})
        case .rankReversed, .holdingsReversed:
            coins.sort(by:{$0.rank > $1.rank})
        case .price:
            coins.sort(by:{$0.currentPrice > $1.currentPrice})
        case .priceReversed:
            coins.sort(by:{$0.currentPrice < $1.currentPrice})
        }
    }
    
    private func sortPortfolioCoinsIfNeeded(coins: [CoinModel]) -> [CoinModel] {
        
        // will only sort by holdings or reversed hodngs if needed
        switch sortOption {
        case .holdings:
            return coins.sorted(by:{$0.currentHoldingsValue > $1.currentHoldingsValue})
        case .holdingsReversed:
            return coins.sorted(by:{$0.currentHoldingsValue < $1.currentHoldingsValue})
        default:
            return coins
        }
    }
    
    private func filterCoins(searchText: String, allCoinsArray: [CoinModel]) -> [CoinModel] {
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
    
    // map for 2nd sub for portfolio coins
    private func mapAllCoinsToPortfolioCoins(allCoins: [CoinModel], portfolioEntities: [PortfolioEntity]) -> [CoinModel] {
        allCoins.compactMap { coin -> CoinModel? in
                
                guard let entity = portfolioEntities.first(where: { $0.coinID == coin.id }) else { return nil }
                
                return coin.updateHoldings(amount: entity.amount)
            }
        // return is coinModel filtered [CoinModel]
    }
    
    
    private func mapGlobalMarketData(marketData: MarketDataModel?, portfolioCoins: [CoinModel]) -> [StatisticModel] {
        var stats : [StatisticModel] = []
        guard let data = marketData else { return stats} // unwrap optional return from data service
        
        // Make the 4 Stats - first 3 general market - last one portfolio specifc
        let marketCap = StatisticModel(title: "Market Cap", value: data.marketCap, percentageChange: data.marketCapChangePercentage24HUsd)
        let volume = StatisticModel(title: "24h Volume", value: data.volume)
        let btcDominance = StatisticModel(title: "BTC Dominance", value: data.btcDominance)
        
        
        
        
        // get current value of portflio - access portfolio coins
        let portfolioValue = portfolioCoins.map { coin -> Double in // will give us an array [Double] mapped from [CoinModle]
            return coin.currentHoldingsValue
        }
        .reduce(0, +)
        
        
        //
        let previousValue = portfolioCoins.map { coin -> Double in
            let currentValue = coin.currentHoldingsValue
            let percentChange = (coin.priceChangePercentage24H ?? 0) / 100 // comes through as whole number 25 instead of 0.25
            let previousValue = currentValue / (1 + percentChange)
            return previousValue // basically just dividing by how much it was multiplied by in last 24
        }
        .reduce(0, +)
        
        
        let percentageChange = (portfolioValue - previousValue) / previousValue * 100

        
        let portfolio = StatisticModel(
            title: "Portfolio Value",
            value: portfolioValue.asCurrencyWith2Decimals(),
            percentageChange: percentageChange)
        
        //append to stat model array on top of this func
        
        stats.append(contentsOf: [
            marketCap, volume, btcDominance, portfolio
        ])
        return stats
    }
    
    // get coins from portfolio coins and sum up current goldings fo each, sotee total and loop to sum up
    
    
}
