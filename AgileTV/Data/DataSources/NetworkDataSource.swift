//
//  NetworkDataSource.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

final class NetworkDataSource: APIRepositoryProtocol {
    private let api: APIClient

    init(api: APIClient) { self.api = api }

    func fetchRepositories(for username: String) async throws -> [Repository] {
        let repositoriesDTO: [RepositoryDTO] = try await api.fetchRepositories(for: username)
        return repositoriesDTO.map { $0.toDomain() }
    }
}
