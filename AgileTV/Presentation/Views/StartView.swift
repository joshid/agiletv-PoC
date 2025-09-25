//
//  StartView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct StartView: View {
    @StateObject private var coordinator = AppCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            HomeView()
                .navigationDestination(for: Destination.self) { destination in
                    destinationView(for: destination)
                }
        }
        .environmentObject(coordinator)
    }
    
    @ViewBuilder
    private func destinationView(for destination: Destination) -> some View {
        switch destination {
        case .home:
            HomeView()
        case .profile(let username):
            ProfileView(username: username)
        }
    }
}
