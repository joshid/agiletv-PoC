//
//  RepositoryAndDataSourceTests.swift
//  AgileTVTests
//
//  Created by Codex on 25/9/25.
//

import XCTest
@testable import AgileTV

final class RepositoryAndDataSourceTests: XCTestCase {

    // MARK: - Helpers
    private func makeMockedClient() -> APIClient {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        return APIClient(session: session)
    }

    override func tearDown() {
        // Reset handler to avoid leakage between tests
        MockURLProtocol.requestHandler = nil
        super.tearDown()
    }

    // MARK: - APIRepository forwarding
    func test_APIRepository_forwardsCallsToDataSource() async throws {
        final class DS: APIRepositoryProtocol {
            var capturedUsernameRepos: String?
            var reposToReturn: [Repository] = []
            var userToReturn: User = User(avatarURL: "")
            func fetchRepositories(for username: String) async throws -> [Repository] {
                capturedUsernameRepos = username
                return reposToReturn
            }
        }

        let ds = DS()
        ds.reposToReturn = [Repository(name: "R1", owner: User(avatarURL: "a"), language: nil)]
        ds.userToReturn = User(avatarURL: "u")
        let sut = APIRepository(dataSource: ds)

        let repos = try await sut.fetchRepositories(for: "john")

        XCTAssertEqual(ds.capturedUsernameRepos, "john")
        XCTAssertEqual(repos.count, 1)
        XCTAssertEqual(repos.first?.name, "R1")
    }
}
