//
//  AvatarView.swift
//  AgileTV
//
//  Created by Jose Hidalgo on 24/9/25.
//

import SwiftUI

struct AvatarView: View {
    let avatarURL: String?

    var body: some View {
        AsyncImage(url: URL(string: avatarURL ?? "")) { image in
            image.resizable()
        } placeholder: {
            Image(systemName: "person.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.gray)
        }
        .frame(width: 100, height: 100)
        .clipShape(Circle())
        .padding(.top)
    }
}
