//
//  John_FriendsAppApp.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import SwiftUI
import FirebaseCore

@main
struct John_FriendsAppApp: App {
    init() { FirebaseApp.configure() }
    
    var body: some Scene {
        WindowGroup {
            RootSwipeView()
        }
    }
}
