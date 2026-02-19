//
//  WeatherManager.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/12/2026.
//

import Foundation
import CoreLocation

class WeatherManager {
    func getActualWeather(latitude: CLLocationDegrees, longitude: CLLocationDegrees) async throws -> ResponseBody {
        let apiKey = "7b9a64fc5988491108cdc6466038d5ea"
        //let apiKey = "my api key"
        guard let urlString = URL(string: "https://api.openweathermap.org/data/2.5/weather?lat=\(latitude)&lon=\(longitude)&appid=\(apiKey)&lang=pl&units=metric") else {fatalError("No url")}
        
        guard let oneCall = URL(string: "https://api.openweathermap.org/data/3.0/onecall?lat=\(latitude)&lon=\(longitude)&exclude=current&appid=\(apiKey)&lang=pl&units=metric") else {fatalError("No url")}
        
        let urlRequest = URLRequest(url: urlString)
        
        let (data,response) = try await URLSession.shared.data(for: urlRequest)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {fatalError("Error fetching weather")}
        
        let decodedData = try JSONDecoder().decode(ResponseBody.self, from: data)
        
        return decodedData
    }
}
