//
//  AgileTvRepository.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

protocol APIRepositoryProtocol {
    func fetchRepositories(for username: String) async throws -> [Repository]
}

final class APIRepository: APIRepositoryProtocol {
    private let dataSource: APIRepositoryProtocol

    init(dataSource: APIRepositoryProtocol) {
        self.dataSource = dataSource
    }

    func fetchRepositories(for username: String) async throws -> [Repository] {
        try await dataSource.fetchRepositories(for: username)
    }
}
