//
//  NASAViewModel.swift
//  NASA_API_Act
//
//  Created by Alumno on 20/08/25.
//

import Foundation

@Observable
class PhotoViewModel : ObservableObject {
    var arrPhotos = [Photo]()
    
    func getPhotosNasa() async throws{
        
        guard let url = URL(string :"https://api.nasa.gov/planetary/apod?api_key=N0PvLmIxbr4OxZudAUVtepcIZl1TNKO4ba7VoB6H&count=10") else {
            print("invalid URL")
            return
        }
        
        let urlRequest = URLRequest(url: url)
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            print("error")
            return
        }
        
        let results = try JSONDecoder().decode([Photo].self, from: data)
        
        print(results)
        
        DispatchQueue.main.async {
            self.arrPhotos = results
        }
    }
}
