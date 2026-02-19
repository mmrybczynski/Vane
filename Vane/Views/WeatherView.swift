//
//  WeatherView.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/12/2026.
//

import SwiftUI

struct WeatherView: View {
    var weather: ResponseBody
    @AppStorage("savedLatitude") var savedLatitude: String?
    @AppStorage("savedLongitude") var savedLongitude: String?
    
    @SwiftUI.State var isNavigatingToLocationSelection = false
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.blue, Color.blue.opacity(0.3), Color.blue.opacity(0.1)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack {
                Text(weather.name)
                    .font(.system(size: 95, weight: .bold))
                HStack{
                    VStack{
                        Text(String(format: "%.0f", weather.main.temp)+"°C")
                            .padding()
                            .font(.system(size: 85, weight: .bold))
                        
                        HStack{
                            Text("Odczuwalna")
                            Text(String(format: "%.0f", weather.main.feelsLike)+"°C")
                        }
                        .font(.system(size: 37, weight: .bold))
                        
                    }
                    Spacer()
                }
     
                Spacer()
                
                Button("Zmień lokalizację") {
                    // Wyczyszczenie zapisanych współrzędnych
                    savedLatitude = nil
                    savedLongitude = nil
                    isNavigatingToLocationSelection = true
                }
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
                .padding(.bottom)
                .fullScreenCover(isPresented: $isNavigatingToLocationSelection) {
                    // Przejście do widoku wyboru lokalizacji
                    ContinentSelectionView()
                }
            }
        }
    }
}

#Preview {
    WeatherView(weather: previewWeather)
}

