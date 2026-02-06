//
//  NetworkingManager.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 1/31/26.
//

import Foundation
import Combine

class NetworkingManager {
    
    
    enum NetworkingError: LocalizedError {
        case badURLResponse(url: URL)
        case unkown
        
        var errorDescription: String? {
            switch self {
            case .badURLResponse(url: let url):
                    return " [🔥] Bad URL Response URL: \(url)"
                case .unkown:
                    return "[⚠️] Unknown Error"
            }
        }
    }
    
    
    static func download(url: URL) -> AnyPublisher<Data, any Error> {
       
        return URLSession.shared.dataTaskPublisher(for: url)
            .subscribe(on: DispatchQueue.global(qos: .background))
            .receive(on: DispatchQueue.main)
            .tryMap( { try handleURLResponse(output: $0, url: url) } )
            .eraseToAnyPublisher() // what does this do?
    }
    
    
    // trymap
    static func handleURLResponse(output: URLSession.DataTaskPublisher.Output, url: URL) throws -> Data {
        guard
            let response = output.response as? HTTPURLResponse,
            response.statusCode >= 200 && response.statusCode < 300
        else {
            throw NetworkingError.badURLResponse(url: url)
        }
        return output.data
    }
    
    
    static func handleCompletion(receivedCompletion: Subscribers.Completion<any Error>) {
        switch receivedCompletion {
        case .failure(let error):
            print(error.localizedDescription)
        case .finished:
            print("Sinking message finished")
        }
    }
    
    
}
