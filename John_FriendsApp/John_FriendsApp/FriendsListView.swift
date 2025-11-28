//
//  FriendsListView.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import SwiftUI

struct FriendsListView: View {
    @State private var friends: [Friend] = []
    @State private var isLoading = true

    private let firebase = FirebaseManager.shared

    var body: some View {
        List {
            ForEach(friends) { friend in
                NavigationLink(destination: MapScreenView(friend: friend)) {
                    FriendRowView(friend: friend)
                }
            }
            .onDelete(perform: deleteFriend)
        }
        .navigationTitle("Friends")
        .onAppear(perform: loadFriends)
    }

    private func loadFriends() {
        isLoading = true
        firebase.fetchFriends { fetched in
            DispatchQueue.main.async {
                self.friends = fetched
                self.isLoading = false
            }
        }
    }

    private func deleteFriend(at offsets: IndexSet) {
        guard let index = offsets.first else { return }

        let friendToDelete = friends[index]

        firebase.deleteFriend(id: friendToDelete.id) { error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Delete failed: \(error.localizedDescription)")
                } else {
                    friends.remove(atOffsets: offsets)
                }
            }
        }
    }
}
