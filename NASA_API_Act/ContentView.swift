//
//  ContentView.swift
//  NASA_API_Act
//
//  Created by Alumno on 20/08/25.
//

import SwiftUI

struct ContentView: View {
    @State var fotoVM = PhotoViewModel()
    
    var body: some View {
        VStack {
            List(fotoVM.arrPhotos) {
                item in Text(item.title)
                AsyncImage(url: URL(string: item.url!))
                    .scaledToFit()
                    .frame(height: 100)
            }
            .task {
                do {
                    try await fotoVM.getPhotosNasa()
                } catch {
                    print("error al llamar a las fotos ")
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
