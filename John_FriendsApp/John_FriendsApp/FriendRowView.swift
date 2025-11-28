//
//  FriendRowView.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import SwiftUI

struct FriendRowView: View {
    let friend: Friend

    var body: some View {
        HStack(spacing: 16) {
            AsyncImage(url: URL(string: "https://flagcdn.com/80x60/\(friend.isoCountryCode.lowercased()).png")) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(0.2)
                case .success(let image):
                    image.resizable().scaledToFit()
                case .failure:
                    Color.gray.opacity(0.2)
                @unknown default:
                    Color.gray.opacity(0.2)
                }
            }
            .frame(width: 40, height: 30)
            .clipShape(RoundedRectangle(cornerRadius: 4))

            VStack(alignment: .leading) {
                Text(friend.name)
                    .font(.headline)

                Text(friend.phone)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
