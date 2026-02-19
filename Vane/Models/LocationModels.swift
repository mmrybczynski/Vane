//
//  LocationModels.swift
//  Vane
//
//  Created by Mateusz Rybczyński on 2/13/2026.
//

import Foundation

struct Continent: Identifiable, Codable {
    let id: UUID
    let name: String
    let countries: [Country]

    enum CodingKeys: String, CodingKey { case id, name, countries }

    init(id: UUID = UUID(), name: String, countries: [Country]) {
        self.id = id
        self.name = name
        self.countries = countries
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.countries = try container.decode([Country].self, forKey: .countries)
    }
}

struct Country: Identifiable, Codable {
    let id: UUID
    let name: String
    let states: [State]?
    let cities: [City]?

    enum CodingKeys: String, CodingKey { case id, name, states, cities }

    init(id: UUID = UUID(), name: String, states: [State]? = nil, cities: [City]? = nil) {
        self.id = id
        self.name = name
        self.states = states
        self.cities = cities
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.states = try container.decodeIfPresent([State].self, forKey: .states)
        self.cities = try container.decodeIfPresent([City].self, forKey: .cities)
    }
}

struct State: Identifiable, Codable {
    let id: UUID
    let name: String
    let cities: [City]

    enum CodingKeys: String, CodingKey { case id, name, cities }

    init(id: UUID = UUID(), name: String, cities: [City]) {
        self.id = id
        self.name = name
        self.cities = cities
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.cities = try container.decode([City].self, forKey: .cities)
    }
}

struct City: Identifiable, Codable {
    let id: UUID
    let name: String
    let latitude: Double
    let longitude: Double

    enum CodingKeys: String, CodingKey { case id, name, latitude, longitude }

    init(id: UUID = UUID(), name: String, latitude: Double, longitude: Double) {
        self.id = id
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        self.name = try container.decode(String.self, forKey: .name)
        self.latitude = try container.decode(Double.self, forKey: .latitude)
        self.longitude = try container.decode(Double.self, forKey: .longitude)
    }
}
