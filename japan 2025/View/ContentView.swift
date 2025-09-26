//
//  ContentView.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var dataModel: CityViewModel
    
    var body: some View {
        if dataModel.isLoading {
            LoadingView()
        } else {
            ListingView()
        }
    }
}

#Preview {
    ContentView()
}
