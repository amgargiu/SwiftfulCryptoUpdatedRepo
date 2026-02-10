//
//  MarketDataModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/3/26.
//

import Foundation


// JSON Data:
/*
 
 URL:
 curl --request GET \
   --url https://api.coingecko.com/api/v3/global \
   --header 'x-cg-demo-api-key: CG-Rs5cdFWwp9gf5rC4fkRnickQ'
 
 
 JSON:
 
 {
   "data": {
     "active_cryptocurrencies": 18944,
     "upcoming_icos": 0,
     "ongoing_icos": 49,
     "ended_icos": 3376,
     "markets": 1467,
     "total_market_cap": {
       "btc": 34869500.50508342,
       "eth": 1173658639.5800357,
       "ltc": 43985309495.25014,
       "bch": 5025310692.200565,
       "bnb": 3513080562.9693255,
       "eos": 28253792327974.89,
       "xrp": 1673291266895.965,
       "xlm": 15046048250202.64,
       "link": 275416067705.8293,
       "dot": 1753427520243.652,
       "yfi": 916822181.6539692,
       "sol": 27055740461.81529,
       "usd": 2669331707942.7017,
       "aed": 9803120697419.572,
       "ars": 3857184317977203.5,
       "aud": 3801032256168.9214,
       "bdt": 325146949672480,
       "bhd": 1006327376567.5667,
       "bmd": 2669331707942.7017,
       "brl": 13983961484984.824,
       "cad": 3640869684360.65,
       "chf": 2069431438563.0747,
       "clp": 2295625268830723.5,
       "cny": 18518755657023.285,
       "czk": 54920920645940.44,
       "dkk": 16851325573676.383,
       "eur": 2256265972797.108,
       "gbp": 1946895766509.9646,
       "gel": 7193848952905.579,
       "hkd": 20859893031474.434,
       "huf": 859369721785318.2,
       "idr": 44767629007077820,
       "ils": 8226989766479.43,
       "inr": 241251663898738.84,
       "jpy": 417191187300218.56,
       "krw": 3870877989638950,
       "kwd": 820152167265.3951,
       "lkr": 823510205239308.8,
       "mmk": 5605329653508879,
       "mxn": 45968126241412.85,
       "myr": 10482465617090.988,
       "ngn": 3705432810380661,
       "nok": 25696679376959.28,
       "nzd": 4421470363709.458,
       "php": 157386461493346.22,
       "pkr": 744097597605340.4,
       "pln": 9531801814629.148,
       "rub": 205544579539911.38,
       "sar": 10010263507287.633,
       "sek": 23729147007015.21,
       "sgd": 3391863745316.924,
       "thb": 84164028751433.38,
       "try": 116131675683252.66,
       "twd": 84289487341706.67,
       "uah": 115140235169620.31,
       "vef": 267280183916.3027,
       "vnd": 69396379905379256,
       "zar": 42515222887930.41,
       "xdr": 1841417124070.609,
       "xag": 30342480377.404243,
       "xau": 526312132.8550625,
       "bits": 34869500505083.418,
       "sats": 3486950050508342
     },
     "total_volume": {
       "btc": 2442276.24852348,
       "eth": 82203604.23295496,
       "ltc": 3080751806.253805,
       "bch": 351975129.1884233,
       "bnb": 246057818.25979018,
       "eos": 1978908929976.4524,
       "xrp": 117198108914.86705,
       "xlm": 1053832310280.7595,
       "link": 19290271179.009888,
       "dot": 122810889865.60606,
       "yfi": 64214657.67903782,
       "sol": 1894996812.6579301,
       "usd": 186961250815.4131,
       "aed": 686615193619.6045,
       "ars": 270159007428271.88,
       "aud": 266226090556.1189,
       "bdt": 22773445588909.14,
       "bhd": 70483643712.40747,
       "bmd": 186961250815.4131,
       "brl": 979443252709.245,
       "cad": 255008228545.9432,
       "chf": 144943953229.65878,
       "clp": 160786675701255.25,
       "cny": 1297062373657.0098,
       "czk": 3846687164935.6953,
       "dkk": 1180274784800.1523,
       "eur": 158029932057.98196,
       "gbp": 136361497010.97722,
       "gel": 503860570947.53815,
       "hkd": 1461036738684.668,
       "huf": 60190660313890.625,
       "idr": 3135545833550372.5,
       "ils": 576222240424.3864,
       "inr": 16897380235508.762,
       "jpy": 29220267370566.3,
       "krw": 271118118644955,
       "kwd": 57443844313.035675,
       "lkr": 57679042875290.195,
       "mmk": 392599930587285.94,
       "mxn": 3219629225608.3447,
       "myr": 734196831952.1271,
       "ngn": 259530260319415.66,
       "nok": 1799807533782.183,
       "nzd": 309681868005.6469,
       "php": 11023421935405.068,
       "pkr": 52116946411376.67,
       "pln": 667611891202.9734,
       "rub": 14396439219136.15,
       "sar": 701123573644.1315,
       "sek": 1662000639341.152,
       "sgd": 237567735224.87823,
       "thb": 5894888238209.974,
       "try": 8133917294889.028,
       "twd": 5903675416998.298,
       "uah": 8064476334072.42,
       "vef": 18720430044.147312,
       "vnd": 4860555153398645,
       "zar": 2977786247461.0703,
       "xdr": 128973723185.00618,
       "xag": 2125201625.3063574,
       "xau": 36863149.823275,
       "bits": 2442276248523.48,
       "sats": 244227624852347.97
     },
     "market_cap_percentage": {
       "btc": 57.306975180464214,
       "eth": 10.283533339479412,
       "usdt": 6.948708703776957,
       "bnb": 3.881489686782074,
       "xrp": 3.6375482403447097,
       "usdc": 2.650232560218856,
       "sol": 2.0944234074716137,
       "trx": 1.0162666113987306,
       "steth": 0.8163329018849088,
       "doge": 0.6851096295113286
     },
     "market_cap_change_percentage_24h_usd": -2.3382863074242857,
     "volume_change_percentage_24h_usd": 5.625982245700748,
     "updated_at": 1770180172
   }
 }
 
 
 
 */



struct GlobalData: Codable {
    let data: MarketDataModel
}


struct MarketDataModel: Codable {
//    let activeCryptocurrencies, upcomingIcos, ongoingIcos, endedIcos: Int
//    let markets: Int
    let totalMarketCap, totalVolume, marketCapPercentage: [String: Double]
    let marketCapChangePercentage24HUsd: Double
//    let updatedAt: Int

    enum CodingKeys: String, CodingKey {
        case totalMarketCap = "total_market_cap"
        case totalVolume = "total_volume"
        case marketCapPercentage = "market_cap_percentage"
        case marketCapChangePercentage24HUsd = "market_cap_change_percentage_24h_usd"
    }
    
    var marketCap: String {
        
        //Long version
        /*
        if let item = totalMarketCap.first(where: { (key, value) -> Bool in
            return key == "usd" // if this is true in that we can get this item in the Dict - enter following closure
        }) {
            return "\(item.value)"
        }
        return "N/A"
         */
        
        //Shorter version
        if let item = totalMarketCap.first(where: { $0.key == "usd"}) {
            return "$" + item.value.formattedWithAbbreviations()
        }
        return ""
    }
    
    
    var volume : String {
        if let item = totalVolume.first(where: { $0.key == "usd"}) { // if let unwrap because .first where is optional if does not find value
            return "$" + item.value.formattedWithAbbreviations()
        }
        return ""

    }
    
    var btcDominance: String {
        if let item = marketCapPercentage.first(where: { $0.key == "btc"}) {
            return item.value.asPercentString()
        }
        return ""
    }
    
    
}


