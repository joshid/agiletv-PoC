//
//  DIContainer.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import Foundation

class DIContainer {
    static let shared = DIContainer()
    
    private init() {}
    
    // MARK: - Data Sources
    
    lazy var apiClient: APIClient = {
        APIClient()
    }()

    lazy var dataSource: APIRepositoryProtocol = {
        NetworkDataSource(api: apiClient)
    }()
        
    // MARK: - Repositories
    
    lazy var apiRepository: APIRepositoryProtocol = {
        APIRepository(dataSource: dataSource)
    }()
    
    // MARK: - Use Cases
    
    lazy var getRepositoriesUseCase: GetRepositoriesUseCase = {
        GetRepositoriesUseCase(repository: apiRepository)
    }()
    
    // MARK: - View Models
    
    func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel(
            getRepositoriesUseCase: getRepositoriesUseCase
        )
    }
}
