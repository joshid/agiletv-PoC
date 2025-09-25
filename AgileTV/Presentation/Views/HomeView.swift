//
//  SearchView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var coordinator: AppCoordinator
    @State var username: String = ""

    var body: some View {
#if os(tvOS)
        VStack(spacing: 16) {
            Text("GitHub Profile Viewer")
                .font(.title2)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.2))
                .padding(.bottom, 48)

            TextField("Type your username", text: self.$username)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .padding(12)
                .frame(maxWidth: 600)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(8)
                .padding(.horizontal)

            Button {
                coordinator.push(.profile(username: self.username))
            } label: {
                Text("Search")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
#else
        VStack(spacing: 16) {
            Text("GitHub Profile Viewer")
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.2))
                .padding(.bottom, 48)

            TextField("Type your username", text: self.$username)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .padding(12)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        .allowsHitTesting(false)
                )
                .padding(.horizontal)

            Button {
                coordinator.push(.profile(username: self.username))
            } label: {
                Text("Search")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
#endif
    }
}
