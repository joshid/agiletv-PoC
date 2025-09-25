//
//  RepositoriesView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct RepositoriesView: View {
    let repositories: [Repository]
    #if os(tvOS)
    @FocusState private var focusedRepoID: String?
    #endif

    var body: some View {
        #if os(tvOS)
        List(repositories, id: \.name) { repo in
            VStack(alignment: .leading, spacing: 6) {
                Text(repo.name)
                    .font(.title3)
                Text(repo.language ?? "Not specified")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.vertical, 8)
            .focusable(true)
            .focused($focusedRepoID, equals: repo.name)
            .contentShape(Rectangle())
        }
        .listRowBackground(Color(.white))
        .listStyle(.plain)
        .defaultFocus($focusedRepoID, repositories.first?.name)
        #else
        List(repositories, id: \.name) { repo in
            VStack(alignment: .leading) {
                Text(repo.name)
                    .font(.headline)
                Text(repo.language ?? "Not specified")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .scrollContentBackground(.hidden)
        .listRowBackground(Color(.systemBackground))
        .listStyle(.plain)
        #endif
    }
}
