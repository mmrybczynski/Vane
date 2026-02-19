//
//  ContinentSelectionView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import SwiftUI

struct ContinentSelectionView: View {
    
    @StateObject private var vm = LocationSelectionViewModel()
    
    var body: some View {
        NavigationStack {
            List(vm.continents) { continent in
                NavigationLink(continent.name) {
                    CountrySelectionView(countries: continent.countries)
                }
            }
            .navigationTitle("Wybierz kontynent")
        }
    }
}

#Preview {
    ContinentSelectionView()
}
