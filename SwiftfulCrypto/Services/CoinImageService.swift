//
//  CoinImageService.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation
import SwiftUI
import Combine


class CoinImageService {
    
    @Published var image: UIImage? = nil
    
    private var imageSubscription: AnyCancellable?
    private let coin : CoinModel
    
    let fileManager = LocalFileManager.instance
    let imageName: String
    let folderName: String = "coin_images"
    
    
    init(coin: CoinModel) {
        self.coin = coin
        self.imageName = coin.id
        getCoins()
    }
    
    private func getCoins() {
        
        // get image returns us optional UIImage - so unwrap it
        if let image = fileManager.get(imageName: imageName, folderName: folderName) {
            self.image = image
            print("got image from FM")
        } else {
            downloadCoinImage()
            print("downloading image")
        }
        
        
    }
    
    
    private func downloadCoinImage() {
        
        guard let url = URL(string: coin.image) else { return }
        
        imageSubscription = NetworkingManager.download(url: url)
            .tryMap({ data -> UIImage? in
                return UIImage(data: data)
            })
            .sink(receiveCompletion: NetworkingManager.handleCompletion, receiveValue: { [weak self] returnedImage in
                
                guard let self = self else { return }
                // returned image optional as trymap says - unwrap to make sure it's there - dont want to save nothing
                guard let downloadedImage = returnedImage else { return }
                
                self.image = downloadedImage
                self.imageSubscription?.cancel()
                self.fileManager.save(image: downloadedImage, imageName: self.imageName, folderName: self.folderName)
            })
    }
    
    
}
