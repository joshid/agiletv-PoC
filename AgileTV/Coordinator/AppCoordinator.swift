//
//  AppCoordinator.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI
import Combine

class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var destination: Destination?

    func push(_ destination: Destination) {
        path.append(destination)
    }

    func dismiss() {
        destination = nil
        path.removeLast()
    }
}

enum Destination: Hashable {
    case home
    case profile(username: String)

    var id: String {
        switch self {
        case .home: return "home"
        case .profile(let username): return "profile_\(username)"
        }
    }
}
