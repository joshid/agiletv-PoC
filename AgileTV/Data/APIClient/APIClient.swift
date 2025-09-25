//
//  APIClient.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

final class APIClient {
    private let session: URLSession
    private let decoder: JSONDecoder

    init(session: URLSession = .shared) {
        self.session = session

        let dec = JSONDecoder()
        dec.keyDecodingStrategy = .convertFromSnakeCase
        dec.dateDecodingStrategy = .iso8601
        self.decoder = dec
    }

    // MARK: - Genérico
    func request<T: Decodable>(_ url: URL) async throws -> T {
        var request = URLRequest(url: url)
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        request.setValue("AgileTVApp/1.0", forHTTPHeaderField: "User-Agent")

        let (data, response) = try await session.data(for: request)

        guard let http = response as? HTTPURLResponse
        else {
            throw URLError(.unknown)
        }
                    
        guard (200...299).contains(http.statusCode) else {
            if http.statusCode == 404 {
                throw DataSourceError.notFound
            } else {
                throw URLError(.badServerResponse)
            }
        }

        return try decoder.decode(T.self, from: data)
    }

    // MARK: - Endpoints específicos
    func fetchRepositories(for username: String) async throws -> [RepositoryDTO] {
        let url = URL(string: "https://api.github.com/users/\(username)/repos")!
        return try await request(url)
    }
}
