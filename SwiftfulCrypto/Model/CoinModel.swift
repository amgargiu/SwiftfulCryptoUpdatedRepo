//
//  CoinModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/30/26.
//

import Foundation

// Coin Gecko URL Info
/*
 
 curl --request GET \
   --url 'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&price_change_percentage=24h&include_tokens=top&order=market_cap_desc&per_page=50&page=1&sparkline=true&precision=0' \
   --header 'x-cg-demo-api-key: CG-Rs5cdFWwp9gf5rC4fkRnickQ'
 
 
 
 JSON sample:
 
 [
   {
     "id": "bitcoin",
     "symbol": "btc",
     "name": "Bitcoin",
     "image": "https://coin-images.coingecko.com/coins/images/1/large/bitcoin.png?1696501400",
     "current_price": 83938,
     "market_cap": 1677103950408,
     "market_cap_rank": 1,
     "fully_diluted_valuation": 1677103950408,
     "total_volume": 62141043391,
     "high_24h": 84368,
     "low_24h": 81953,
     "price_change_24h": 1214.14,
     "price_change_percentage_24h": 1.4677,
     "market_cap_change_24h": 24249271567,
     "market_cap_change_percentage_24h": 1.46711,
     "circulating_supply": 19982512,
     "total_supply": 19982512,
     "max_supply": 21000000,
     "ath": 126080,
     "ath_change_percentage": -33.42504,
     "ath_date": "2025-10-06T18:57:42.558Z",
     "atl": 67.81,
     "atl_change_percentage": 123685.38364,
     "atl_date": "2013-07-06T00:00:00.000Z",
     "roi": null,
     "last_updated": "2026-01-31T04:10:28.619Z",
     "sparkline_in_7d": {
       "price": [
         89481.19822572527,
         ...
         84022.41738125011
       ]
     },
     "price_change_percentage_24h_in_currency": 1.4677038665461364
   },
 
 
 */



struct CoinModel: Identifiable, Codable, Hashable {
    
    let id, symbol, name: String
    let image: String
    let currentPrice: Double
    let marketCap, marketCapRank, fullyDilutedValuation: Double?
    let totalVolume, high24H, low24H: Double?
    let priceChange24H, priceChangePercentage24H: Double?
    let marketCapChange24H: Double?
    let marketCapChangePercentage24H: Double?
    let circulatingSupply, totalSupply, maxSupply, ath: Double?
    let athChangePercentage: Double?
    let athDate: String?
    let atl, atlChangePercentage: Double?
    let atlDate: String?
    let lastUpdated: String?
    let sparklineIn7D: SparklineIn7D?
    let priceChangePercentage24HInCurrency: Double?
    // Add below for how many the current users is holding
    let currentHoldings: Double?
    
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case currentPrice = "current_price"
        case marketCap = "market_cap"
        case marketCapRank = "market_cap_rank"
        case fullyDilutedValuation = "fully_diluted_valuation"
        case totalVolume = "total_volume"
        case high24H = "high_24h"
        case low24H = "low_24h"
        case priceChange24H = "price_change_24h"
        case priceChangePercentage24H = "price_change_percentage_24h"
        case marketCapChange24H = "market_cap_change_24h"
        case marketCapChangePercentage24H = "market_cap_change_percentage_24h"
        case circulatingSupply = "circulating_supply"
        case totalSupply = "total_supply"
        case maxSupply = "max_supply"
        case ath
        case athChangePercentage = "ath_change_percentage"
        case athDate = "ath_date"
        case atl
        case atlChangePercentage = "atl_change_percentage"
        case atlDate = "atl_date"
        case lastUpdated = "last_updated"
        case sparklineIn7D = "sparkline_in_7d"
        case priceChangePercentage24HInCurrency = "price_change_percentage_24h_in_currency"
        case currentHoldings
}
    
    
    func updateHoldings(amount: Double) -> CoinModel {
        return CoinModel(id: id, symbol: symbol, name: name, image: image, currentPrice: currentPrice, marketCap: marketCap, marketCapRank: marketCapRank, fullyDilutedValuation: fullyDilutedValuation, totalVolume: totalVolume, high24H: high24H, low24H: low24H, priceChange24H: priceChange24H, priceChangePercentage24H: priceChangePercentage24H, marketCapChange24H: marketCapChange24H, marketCapChangePercentage24H: marketCapChangePercentage24H, circulatingSupply: circulatingSupply, totalSupply: totalSupply, maxSupply: maxSupply, ath: ath, athChangePercentage: athChangePercentage, athDate: athDate, atl: atl, atlChangePercentage: atlChangePercentage, atlDate: atlDate, lastUpdated: lastUpdated, sparklineIn7D: sparklineIn7D, priceChangePercentage24HInCurrency: priceChangePercentage24HInCurrency, currentHoldings: amount)
    }
    
    var currentHoldingsValue: Double {
        return (currentHoldings ?? 0) * currentPrice
    }
    
    var rank : Int {
        return Int(marketCapRank ?? 0)
    }
    
    func hash(into hasher: inout Hasher) {
        // We only need to hash the id because it's guaranteed to be unique
        hasher.combine(id)
    }

    static func == (lhs: CoinModel, rhs: CoinModel) -> Bool {
        return lhs.id == rhs.id
    }
    
    
}


struct SparklineIn7D: Codable {
    let price: [Double]?
}

