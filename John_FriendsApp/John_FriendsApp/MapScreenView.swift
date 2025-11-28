//
//  MapScreenView.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import SwiftUI
import MapKit

struct MapScreenView: View {
    let friend: Friend
    @StateObject private var locationManager = LocationManager()

    var body: some View {
        MapViewRepresentable(friend: friend, userLocation: locationManager.userLocation)
            .edgesIgnoringSafeArea(.all)
            .onAppear { locationManager.requestLocation() }
    }
}

struct MapViewRepresentable: UIViewRepresentable {
    let friend: Friend
    var userLocation: CLLocation?

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.showsUserLocation = true
        mapView.delegate = context.coordinator
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.removeAnnotations(uiView.annotations)

        let friendCoord = CLLocationCoordinate2D(latitude: friend.latitude, longitude: friend.longitude)
        let annotation = MKPointAnnotation()
        annotation.coordinate = friendCoord
        annotation.title = friend.name
        annotation.subtitle = "\(friend.city), \(friend.country)"
        uiView.addAnnotation(annotation)

        var region: MKCoordinateRegion
        if let user = userLocation {
            let centerLat = (user.coordinate.latitude + friend.latitude) / 2.0
            let centerLon = (user.coordinate.longitude + friend.longitude) / 2.0
            let latDelta = abs(user.coordinate.latitude - friend.latitude) * 2.5 + 0.01
            let lonDelta = abs(user.coordinate.longitude - friend.longitude) * 2.5 + 0.01
            region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: centerLat, longitude: centerLon),
                                        span: MKCoordinateSpan(latitudeDelta: max(0.02, latDelta),
                                                               longitudeDelta: max(0.02, lonDelta)))
        } else {
            region = MKCoordinateRegion(center: friendCoord,
                                        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
        }

        uiView.setRegion(region, animated: true)
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapViewRepresentable
        init(_ parent: MapViewRepresentable) { self.parent = parent }
    }
}
