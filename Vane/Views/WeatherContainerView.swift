//
//  WeatherContainerView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import SwiftUI

struct WeatherContainerView: View {
    
    @StateObject private var vm = WeatherViewModel()
    let lat: Double
    let lon: Double
    
    var body: some View {
        Group {
            if let weather = vm.weather {
                WeatherView(weather: weather)
            } else {
                LoadingView()
            }
        }
        .task {
            await vm.fetchWeather(lat: lat, lon: lon)
        }
    }
}


#Preview {
    WeatherContainerView(lat: 33.323, lon: -122.092)
}
