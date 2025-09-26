//
//  LoadingView.swift
//  japan 2025
//
//  Created by Ranadheer on 26/09/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack {
            Image(systemName: "antenna.radiowaves.left.and.right")
                .font(.system(size: 72))
            
            Text("Loading")
                .font(.title3)
        }
    }
}

#Preview {
    LoadingView()
}
