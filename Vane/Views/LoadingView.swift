//
//  LoadingView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/12/2026.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ProgressView()
            .progressViewStyle(.circular)
            .frame(width: 100, height: 100)
            .scaleEffect(1.5)
    }
}

#Preview {
    LoadingView()
}
