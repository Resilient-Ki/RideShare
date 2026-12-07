//
//  MyPostedRideView.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/1/26.
//  PostARideView.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/1/26.
//

import SwiftUI

struct DriverView: View {
    // @Environment(RideStore.self) private var store
    //@Environment(\.dismiss) private var dismiss
    
    //Driver's  View
    @State private var fromLocation = "Hamtramck"
    @State private var toLocation = "Detroit Metro Airport"
    @State private var pickupSpot = "Caniff St & Joseph Campau"
    @State private var startTime = Date()
    @State private var isPaid = true
    @State private var price = 8
    @State private var seats = 4
    @State private var showConfirmation = false
    
    private var canPost: Bool {
        !pickupSpot.isEmpty
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // HEADER
            //  HStack(spacing: 8)
            
        }
    }
}
