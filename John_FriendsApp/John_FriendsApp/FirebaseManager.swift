//
//  FirebaseManager.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import Foundation
import FirebaseFirestore

class FirebaseManager {
    static let shared = FirebaseManager()
    private init() {}
    private let db = Firestore.firestore()

    func addFriend(_ friend: Friend, completion: @escaping (Error?) -> Void) {
        let data: [String: Any] = [
            "name": friend.name,
            "phone": friend.phone,
            "email": friend.email ?? "",
            "city": friend.city,
            "country": friend.country,
            "isoCountryCode": friend.isoCountryCode,
            "latitude": friend.latitude,
            "longitude": friend.longitude
        ]
        db.collection("friends").document(friend.id).setData(data, completion: completion)
    }

    func fetchFriends(completion: @escaping ([Friend]) -> Void) {
        db.collection("friends").getDocuments { snap, err in
            guard let docs = snap?.documents, err == nil else { completion([]); return }

            let friends = docs.compactMap { doc -> Friend? in
                let d = doc.data()

                return Friend(
                    id: doc.documentID,
                    name: d["name"] as? String ?? "",
                    phone: d["phone"] as? String ?? "",
                    email: d["email"] as? String,
                    city: d["city"] as? String ?? "",
                    country: d["country"] as? String ?? "",
                    isoCountryCode: d["isoCountryCode"] as? String ?? "",
                    latitude: d["latitude"] as? Double ?? 0,
                    longitude: d["longitude"] as? Double ?? 0
                )
            }

            completion(friends.sorted { $0.name < $1.name })
        }
    }

    func deleteFriend(id: String, completion: @escaping (Error?) -> Void) {
        db.collection("friends").document(id).delete(completion: completion)
    }
}
