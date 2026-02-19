//
//  ContentView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/5/2026.
//

import SwiftUI

struct ContentView: View {
    
    @AppStorage("savedLatitude") var savedLatitude: Double?
    @AppStorage("savedLongitude") var savedLongitude: Double?
    
    var body: some View {
        if let lat = savedLatitude,
           let lon = savedLongitude {
            
            WeatherContainerView(lat: lat, lon: lon)
            
        } else {
            ContinentSelectionView()
        }
    }
}


#Preview {
    ContentView()
}
