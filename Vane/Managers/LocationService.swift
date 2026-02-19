//
//  LocationService.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import Foundation

class LocationService {
    
    static let shared = LocationService()
    
    func loadLocations() -> [Continent] {
        guard let url = Bundle.main.url(forResource: "Locations", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Continent].self, from: data)
        else {
            return []
        }
        print("Załadowano lokalizacje: \(decoded)")
        return decoded
    }
}
