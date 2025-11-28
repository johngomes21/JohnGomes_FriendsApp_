//
//  Friend.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import Foundation
import CoreLocation

struct Friend: Identifiable, Codable {
    var id: String
    var name: String
    var phone: String
    var email: String?
    var city: String
    var country: String
    var isoCountryCode: String
    var latitude: Double
    var longitude: Double
}
