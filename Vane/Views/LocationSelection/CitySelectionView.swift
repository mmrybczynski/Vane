//
//  CitySelectionView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import SwiftUI

struct CitySelectionView: View {
    
    let cities: [City]
    
    @AppStorage("savedLatitude") var savedLatitude: Double?
    @AppStorage("savedLongitude") var savedLongitude: Double?
    
    var body: some View {
        
        List(cities) { city in
            Button(city.name) {
                savedLatitude = city.latitude
                savedLongitude = city.longitude
            }
        }
        .navigationTitle("Wybierz miasto")
        .onAppear { print(cities) }
    }
}


#Preview {
    ContentView()
}
