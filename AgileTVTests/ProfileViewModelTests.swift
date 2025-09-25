//
//  ProfileViewModelTests.swift
//  AgileTVTests
//
//  Created by Codex on 25/9/25.
//

import XCTest
@testable import AgileTV

// Use a fake repository to drive both use cases
final class FakeRepository: APIRepositoryProtocol {
    var reposToReturn: [Repository] = []
    var reposError: Error?

    func fetchRepositories(for username: String) async throws -> [Repository] {
        if let reposError { throw reposError }
        return reposToReturn
    }
}

@MainActor
final class ProfileViewModelTests: XCTestCase {

    private func makeSUT(repos: [Repository] = [], reposError: Error? = nil) -> ProfileViewModel {
        let repo = FakeRepository()
        repo.reposToReturn = repos
        repo.reposError = reposError
        let getRepos = GetRepositoriesUseCase(repository: repo)
        return ProfileViewModel(getRepositoriesUseCase: getRepos)
    }

    func test_search_success_setsRepositoriesAndUser_andStopsLoading() async {
        let repositories = [
            Repository(name: "R1", owner: User(avatarURL: "a"), language: "Swift"),
            Repository(name: "R2", owner: User(avatarURL: "b"), language: nil)
        ]
        let sut = makeSUT(repos: repositories)

        await sut.search(username: "octocat")

        XCTAssertFalse(sut.isLoading)
        XCTAssertNil(sut.errorMessage)
        XCTAssertFalse(sut.showErrorAlert)
        XCTAssertEqual(sut.repositories.count, 2)
        XCTAssertEqual(sut.repositories.first?.name, "R1")
        XCTAssertEqual(sut.repositories.first?.owner.avatarURL, "a")
    }

    func test_search_withEmptyUsername_setsValidationError_andKeepsAlertHidden() async {
        let sut = makeSUT()

        await sut.search(username: "   ")

        XCTAssertFalse(sut.isLoading)
        XCTAssertEqual(sut.errorMessage, "Username empty")
        XCTAssertFalse(sut.showErrorAlert)
        XCTAssertTrue(sut.repositories.isEmpty)
    }

    func test_search_failure_showsNetworkAlert_andClearsData() async {
        enum Dummy: Error { case any }
        let sut = makeSUT(reposError: Dummy.any)

        await sut.search(username: "octocat")

        XCTAssertFalse(sut.isLoading)
        XCTAssertEqual(sut.errorMessage, "A network error has occurred.\nCheck your Internet connection and try again later.")
        XCTAssertTrue(sut.showErrorAlert)
        XCTAssertTrue(sut.repositories.isEmpty)
    }
}

