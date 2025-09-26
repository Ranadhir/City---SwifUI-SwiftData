//
//  ItemView.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import SwiftUI

struct ItemView: View {
    @EnvironmentObject var dataModel: CityViewModel
    var item: Item
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Image(item.id)
                .resizable()
                .scaledToFill()
                .frame(height: 400)
            VStack {
                Rectangle()
                    .fill(.white)
                    .frame(height: 3)
                
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.id)
                        
                        Text(item.description)
                            .font(.body)
                    }
                    
                    Spacer()
                    
                    Button {
                        dataModel.add(to: item)
                    } label: {
                        Label(dataModel.count(for: item),
                              systemImage: "hand.thumbsup")
                    }
                    .buttonStyle(.plain)
                }
                .font(.title3.bold())
                .padding(10)
                .padding(.horizontal, 10)
                .background(.blue)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
            }
        }
        .frame(width: 320)
        .clipShape(RoundedRectangle(cornerRadius: 25))
        .shadow(color: .black.opacity(0.2),
                radius: 2)
        .padding(4)
    }
}

#Preview {
    ItemView(item: Item(id: "Go Go Curry", description: "Excellent curry and rice."))
        .environmentObject(CityViewModel())
}
