//
//  GetRepositoriesUseCase.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

class GetRepositoriesUseCase {
    private let repository: APIRepositoryProtocol

    init(repository: APIRepositoryProtocol) {
        self.repository = repository
    }

    func execute(username: String) async throws -> [Repository] {
        let repositories = try await repository.fetchRepositories(for: username)
        return repositories
    }
}
