//
//  DetailViewModel.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/13/26.
//

import Foundation
import Combine

class DetailViewModel: ObservableObject {
    
    @Published var coinDetail: CoinDetailModel?
    private let coinDetailService : CoinDetailDataService
    private var cancellables = Set<AnyCancellable>()

    
    init(coin: CoinModel) {
        coinDetailService = CoinDetailDataService(coin: coin)
        addSubscribers()
    }
    
    private func addSubscribers() {
        coinDetailService.$coinDetails
            .sink { [weak self] returnedCoinDetails in
                print("returned coin detail data")
                print(returnedCoinDetails)
                self?.coinDetail = returnedCoinDetails
            }
            .store(in: &cancellables)
    }
    
    
    
}
