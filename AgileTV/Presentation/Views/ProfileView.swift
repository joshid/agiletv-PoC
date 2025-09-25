//
//  ProfileView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var coordinator: AppCoordinator
    @StateObject private var viewModel: ProfileViewModel
    let username: String

    init(username: String, container: DIContainer = .shared) {
        self.username = username
        _viewModel = StateObject(wrappedValue: container.makeProfileViewModel())
    }

    var body: some View {
        VStack{
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                AvatarView(avatarURL: viewModel.repositories.first?.owner.avatarURL ?? "")
                
                Text(username)
                    .padding(.bottom, 4)
                
                if viewModel.repositories.isEmpty {
                    EmptyView()
                } else {
                    RepositoriesView(repositories: viewModel.repositories)
                }
            }

        }
        .navigationTitle("Profile")
        #if !os(tvOS)
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGray6))
        #endif
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .alert(
            "",
            isPresented: $viewModel.showErrorAlert,
            actions: {
                Button("OK", role: .cancel) {
                    coordinator.dismiss()
                }
            },
            message: {
                Text(viewModel.errorMessage ?? "A network error has occurred. Check your Internet connection and try again later.")
            }
        )
        .task(id: username) {
            await viewModel.search(username: username)
        }
    }
}
