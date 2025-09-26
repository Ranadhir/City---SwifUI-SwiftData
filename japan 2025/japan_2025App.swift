//
//  japan_2025App.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import SwiftUI

@main
struct japan_2025App: App {
    @StateObject private var dataModel = CityViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(dataModel)
        }
    }
}
