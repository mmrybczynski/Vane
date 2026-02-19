//
//  StateSelectionView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import SwiftUI

struct StateSelectionView: View {
    
    let states: [State]
    
    var body: some View {
        List(states) { state in
            NavigationLink(state.name) {
                CitySelectionView(cities: state.cities)
            }
        }
        .navigationTitle("Wybierz stan")
    }
}
