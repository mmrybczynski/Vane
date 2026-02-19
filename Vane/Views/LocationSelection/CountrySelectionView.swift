//
//  CountrySelectionView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import SwiftUI

struct CountrySelectionView: View {
    
    let countries: [Country]
    
    var body: some View {
        List(countries) { country in
            
            NavigationLink(country.name) {
                if let states = country.states {
                    StateSelectionView(states: states)
                } else if let cities = country.cities {
                    CitySelectionView(cities: cities)
                }
            }
            
            
        }
        .navigationTitle("Wybierz kraj")
    }
}
