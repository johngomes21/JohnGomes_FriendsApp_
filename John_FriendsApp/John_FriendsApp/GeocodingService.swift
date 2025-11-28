//
//  GeocodingService.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import Foundation
import CoreLocation

class GeocodingService {
    private let geocoder = CLGeocoder()

    func geocode(address: String, completion: @escaping (Result<CLPlacemark, Error>) -> Void) {
        geocoder.geocodeAddressString(address) { placemarks, error in
            if let error = error { completion(.failure(error)); return }
            if let placemark = placemarks?.first {
                completion(.success(placemark))
            } else {
                completion(.failure(NSError(domain: "Geocode", code: 0, userInfo: [NSLocalizedDescriptionKey: "No placemark found"])))
            }
        }
    }
}
