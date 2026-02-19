//
//  LocationSelectionViewModel.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import Foundation
import SwiftUI
internal import Combine

class LocationSelectionViewModel: ObservableObject {
    
    @Published var continents: [Continent] = []
    @Published var selectedCity: City?
    
    init() {
        continents = LocationService.shared.loadLocations()
    }
}
