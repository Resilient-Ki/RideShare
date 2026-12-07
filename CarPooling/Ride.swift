//
//  Ride.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/2/26.
//

import SwiftUI
import Observation

struct Ride: Identifiable {
    let id = UUID()
    let from: String
    let to: String
    let pickupSpot: String
    let startTime: Date
    let isPaid: Bool
    let price: Int
    let seats: Int
}

@Observable
class RideStore {
    var rides: [Ride] = []

    func add(_ ride: Ride) {
        rides.append(ride)
    }
}
