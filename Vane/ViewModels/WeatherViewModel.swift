//
//  WeatherViewModel.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import Foundation
internal import Combine

@MainActor
class WeatherViewModel: ObservableObject {
    
    @Published var weather: ResponseBody?
    @Published var isLoading = false
    
    private let weatherManager = WeatherManager()
    
    func fetchWeather(lat: Double, lon: Double) async {
        isLoading = true
        do {
            weather = try await weatherManager.getActualWeather(latitude: lat, longitude: lon)
        } catch {
            print(error)
        }
        isLoading = false
    }
}
