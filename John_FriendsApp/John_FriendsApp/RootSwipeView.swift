//
//  RootSwipeView.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-27.
//

import SwiftUI

struct RootSwipeView: View {
    var body: some View {
        TabView {
            AddFriendView()
                .tabItem { Label("Add", systemImage: "person.badge.plus") }
                .tag(0)

            NavigationStack {
                FriendsListView()
            }
            .tabItem { Label("Friends", systemImage: "list.bullet") }
            .tag(1)
        }
        .tabViewStyle(.page)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
}
