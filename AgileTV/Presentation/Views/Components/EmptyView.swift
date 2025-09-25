//
//  EmptyView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct EmptyView: View {
    var body: some View {
        VStack {
            Image(systemName: "tray")
                .resizable()
                .scaledToFit()
                .frame(width: 50, height: 50)
                .foregroundColor(.gray)
            Text("No repositories found")
                .font(.headline)
                .foregroundColor(.gray)
                .padding()
        }
        .frame(maxHeight: .infinity)
    }
}
