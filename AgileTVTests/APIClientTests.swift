//
//  APIClientTests.swift
//  AgileTVTests
//
//  Created by Codex on 25/9/25.
//

import XCTest
@testable import AgileTV

// MARK: - URLProtocol Mock
final class MockURLProtocol: URLProtocol {
    static var requestHandler: ((URLRequest) throws -> (HTTPURLResponse, Data))?
    private static let handledKey = "MockURLProtocolHandledKey"

    override class func canInit(with request: URLRequest) -> Bool {
        guard let scheme = request.url?.scheme?.lowercased(), scheme == "http" || scheme == "https" else {
            return false
        }
        if URLProtocol.property(forKey: handledKey, in: request) as? Bool == true { return false }
        return true
    }
    // Ensure task-based APIs also use our protocol to avoid undefined behavior
    override class func canInit(with task: URLSessionTask) -> Bool {
        if let req = task.currentRequest { return canInit(with: req) }
        return false
    }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func startLoading() {
        guard let handler = MockURLProtocol.requestHandler else {
            fatalError("MockURLProtocol.requestHandler not set")
        }
        do {
            let (response, data) = try handler(request)
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }
    override func stopLoading() {}
}

final class APIClientTests: XCTestCase {

    // Helper to build an APIClient with mocked URLSession
    private func makeSUT() -> APIClient {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        return APIClient(session: session)
    }

    override func tearDown() {
        // Avoid cross-test interference and potential races
        MockURLProtocol.requestHandler = nil
        super.tearDown()
    }

    func test_fetchRepositories_success_decodesDTO() async throws {
        let sut = makeSUT()

        let json = """
        [
          {
            "name": "RepoOne",
            "owner": { "avatar_url": "https://example.com/avatar.png" },
            "language": "Swift"
          }
        ]
        """.data(using: .utf8)!

        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
            return (response, json)
        }

        let repos = try await sut.fetchRepositories(for: "any")
        XCTAssertEqual(repos.count, 1)
        XCTAssertEqual(repos.first?.name, "RepoOne")
//        XCTAssertEqual(repos.first?.owner?.avatarURL, "https://example.com/avatar.png")
        XCTAssertEqual(repos.first?.language, "Swift")
    }

    func test_request_non2xx_throwsBadServerResponse() async {
        let sut = makeSUT()

        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: request.url!, statusCode: 500, httpVersion: nil, headerFields: nil)!
            return (response, Data())
        }

        await XCTAssertThrowsErrorAsync(try await sut.fetchRepositories(for: "any")) { error in
            let urlError = error as? URLError
            XCTAssertEqual(urlError?.code, .badServerResponse)
        }
    }
}

// MARK: - Async Throwing Assert Helper
func XCTAssertThrowsErrorAsync<T>(_ expression: @autoclosure () async throws -> T, _ message: @autoclosure () -> String = "", file: StaticString = #filePath, line: UInt = #line, _ errorHandler: (Error) -> Void = { _ in }) async {
    do {
        _ = try await expression()
        XCTFail(message(), file: file, line: line)
    } catch {
        errorHandler(error)
    }
}
