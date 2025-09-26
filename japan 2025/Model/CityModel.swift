//
//  CityModel.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import Foundation

struct CityModel: Decodable, Identifiable {
    let id: String
    let icon: String
    let items: [Item]
}

struct Item: Decodable, Identifiable {
    let id: String
    let description: String
}
