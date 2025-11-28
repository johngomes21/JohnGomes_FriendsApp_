//
//  AddFriendView.swift
//  John_FriendsApp
//
//  Created by John Gomes on 2025-11-26.
//

import SwiftUI
import CoreLocation

struct AddFriendView: View {
    @State private var name = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var address = ""
    @State private var isLoading = false
    @State private var message = ""

    private let geocoder = GeocodingService()
    private let firebase = FirebaseManager.shared

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {

                    TextField("Name", text: $name)
                        .textFieldStyle(.roundedBorder)

                    TextField("Phone", text: $phone)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numberPad)

                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)

                    TextField("Full Address (City, Country)", text: $address)
                        .textFieldStyle(.roundedBorder)

                    if isLoading {
                        ProgressView("Saving...")
                    }

                    Button("Save Friend") { saveFriend() }
                        .buttonStyle(.borderedProminent)

                    if !message.isEmpty {
                        Text(message)
                            .foregroundColor(.red)
                            .font(.subheadline)
                    }
                }
                .padding()
            }
            .navigationTitle("Add Friend")
        }
    }

    private func saveFriend() {
        guard !name.isEmpty else { message = "Name required"; return }
        guard Validators.isValidPhone(phone) else { message = "Invalid phone"; return }
        guard !address.isEmpty else { message = "Address required"; return }

        isLoading = true
        message = ""

        geocoder.geocode(address: address) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let placemark):
                    let friend = Friend(
                        id: UUID().uuidString,
                        name: name,
                        phone: phone,
                        email: email.isEmpty ? nil : email,
                        city: placemark.locality ?? "",
                        country: placemark.country ?? "",
                        isoCountryCode: placemark.isoCountryCode ?? "",
                        latitude: placemark.location?.coordinate.latitude ?? 0,
                        longitude: placemark.location?.coordinate.longitude ?? 0
                    )

                    firebase.addFriend(friend) { error in
                        DispatchQueue.main.async {
                            isLoading = false
                            if let error = error {
                                message = "Save failed: \(error.localizedDescription)"
                            } else {
                                message = "Friend saved!"
                                resetFields()
                            }
                        }
                    }

                case .failure(let err):
                    isLoading = false
                    message = "Geocoding failed: \(err.localizedDescription)"
                }
            }
        }
    }

    private func resetFields() {
        name = ""
        phone = ""
        email = ""
        address = ""
    }
}
