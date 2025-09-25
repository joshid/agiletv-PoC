//
//  SearchViewModel.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation
import Combine

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var repositories: [Repository] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var showErrorAlert = false
    
    private let getRepositoriesUseCase: GetRepositoriesUseCase
    
    init(
        getRepositoriesUseCase: GetRepositoriesUseCase,
    ) {
        self.getRepositoriesUseCase = getRepositoriesUseCase
    }

    func search(username: String) async {
        let trimmed = username.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty
        else {
            errorMessage = "Username empty"
            repositories = []
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let repos = try await getRepositoriesUseCase.execute(username: username)
            repositories = repos
            isLoading = false
        } catch is CancellationError {
            isLoading = false
        } catch DataSourceError.notFound {
            errorMessage = "User not found.\nPlease enter another name."
            showErrorAlert = true
            repositories = []
            isLoading = false
        } catch {
            errorMessage = "A network error has occurred.\nCheck your Internet connection and try again later."
            showErrorAlert = true
            repositories = []
            isLoading = false
        }
    }
}
