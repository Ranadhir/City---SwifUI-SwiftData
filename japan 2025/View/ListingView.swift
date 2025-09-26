//
//  ListingView.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import SwiftUI

struct ListingView: View {
    @EnvironmentObject var dataModel: CityViewModel

    var body: some View {
        NavigationStack {
            List {
                ForEach(dataModel.categories) { category in
                    Section {
                        let items = dataModel.matchingItems(for: category)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(items) { item in
                                    ItemView(item: item)
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        .listRowInsets(EdgeInsets())
                    } header: {
                        Text(dataModel.title(for: category))
                            .font(.title3.bold())
                            .textCase(.uppercase)
                    }
                    .listRowSeparator(.hidden)
                }
            }
            .listStyle(.plain)
            .navigationTitle("🎌 Japan 2025")
            .searchable(text: $dataModel.searchText)
            .toolbar {
                Button(action: dataModel.reset) {
                    Label("Erase data", systemImage: "eraser")
                }
            }
        }
    }
}

#Preview {
    ListingView()
        .environmentObject(CityViewModel())
}

