//
//  LocalFileManager.swift
//  SwiftfulCrypto
//
//  Created by Antonio Gargiulo on 2/2/26.
//

import Foundation
import SwiftUI



class LocalFileManager {
    
    static let instance = LocalFileManager()
    private init() {}
        

    
    //save
    
    func save(image: UIImage, imageName: String, folderName: String) {
        
        // create folder
        createFolderIfNeeded(folderName: folderName)
        
        // get path and data for image
        guard let imageData = image.pngData() else { return }
        guard let path = imagePath(imageName: imageName, folderName: folderName) else { return }
        
        // save image to path
        do {
            try imageData.write(to: path)
        } catch let error {
            print("error: \(error)")
        }
        
    }
    

    //get - UIImage
    func get(imageName: String, folderName: String) -> UIImage? {
        
        guard let path = imagePath(imageName: imageName, folderName: folderName) else { return nil }
        guard FileManager.default.fileExists(atPath: path.path) else { return nil }
        
        return UIImage(contentsOfFile: path.path)
    }
    
    
    
    
    //Create the folder if needed
    private func createFolderIfNeeded(folderName: String) {
        
        guard let url = folderPath(folderName: folderName) else { return }
        
        if !FileManager.default.fileExists(atPath: url.path) {
            do {
                try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)

            } catch let error {
                print("error creating foldr \(error)")
            }
        }
        
    }
    
    
    //manually make folder path - URL
    private func folderPath(folderName: String) -> URL? {
        guard let path = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first else { return nil }
        return path.appendingPathComponent(folderName)
    }
    
    
    //manually make image path - URL
    private func imagePath(imageName: String, folderName: String) -> URL? {
        guard let folderPath = folderPath(folderName: folderName) else { return nil }
        let imagePath = folderPath.appendingPathComponent(imageName + ".png")
        return imagePath
    }
    
    
    
}
