//
//  PostARideView.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/1/26.
//

import SwiftUI

struct PostARideView: View {
    @Environment(RideStore.self) private var store
    @Environment(\.dismiss) private var dismiss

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
            HStack(spacing: 8) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title3.bold())
                        .foregroundStyle(Color.primary)
                }
                Text("Post a ride")
                    .font(.title)
                    .fontWeight(.bold)
            }

            // FROM / TO
            ZStack {
                VStack(spacing: 12) {
                    LocationField(label: "FROM", place: fromLocation, isFromField: true)
                    LocationField(label: "TO", place: toLocation)
                }

                Button {
                    swap(&fromLocation, &toLocation)
                } label: {
                    Image(systemName: "arrow.up.arrow.down")
                        .font(.caption.bold())
                        .foregroundStyle(brandGreen)
                        .frame(width: 36, height: 36)
                        .background(Circle().fill(Color("Surface White")))
                        .overlay(Circle().stroke(brandGreen, lineWidth: 1.5))
                }
            }

            // PICKUP SPOT
            FormSection("PICKUP SPOT") {
                TextField("Where should riders meet you?", text: $pickupSpot)
                    .fontWeight(.semibold)
                    .card()
            }

            // START TIME
            FormSection("START TIME") {
                HStack {
                    DatePicker("Start time", selection: $startTime)
                        .labelsHidden()
                    Spacer()
                    Image(systemName: "calendar")
                        .foregroundStyle(brandGreen)
                }
                .card()
            }

            // PAYMENT
            FormSection("PAYMENT") {
                HStack(spacing: 0) {
                    Button {
                        isPaid = true
                    } label: {
                        Text("Paid")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(isPaid ? brandGreen : Color.clear)
                            .foregroundStyle(isPaid ? Color.white : Color.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Button {
                        isPaid = false
                    } label: {
                        Label("Volunteer (free)", systemImage: "heart")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(isPaid ? Color.clear : brandGreen)
                            .foregroundStyle(isPaid ? Color.primary : Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .buttonStyle(.plain)
                .background(Color.gray.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            // PRICE (only when paid)
            if isPaid {
                HStack {
                    Text("$")
                    TextField("0", value: $price, format: .number)
                        .keyboardType(.numberPad)
                    Spacer()
                    Text("per person")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .fontWeight(.semibold)
                .card()
            }

            // SEATS
            FormSection("HOW MANY PEOPLE CAN COME") {
                HStack {
                    Button {
                        if seats > 1 { seats -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .foregroundStyle(brandGreen)
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(brandGreen, lineWidth: 1.5))
                    }

                    Spacer()

                    VStack(spacing: 6) {
                        Text("\(seats)")
                            .font(.title)
                            .fontWeight(.bold)
                        HStack(spacing: 4) {
                            ForEach(0..<seats, id: \.self) { _ in
                                Circle()
                                    .fill(brandGreen)
                                    .frame(width: 5, height: 5)
                            }
                        }
                    }

                    Spacer()

                    Button {
                        if seats < 8 { seats += 1 }
                    } label: {
                        Image(systemName: "plus")
                            .foregroundStyle(brandGreen)
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(brandGreen, lineWidth: 1.5))
                    }
                }
                .card()
            }

            Spacer()

            // POST RIDE BUTTON
            Button {
                postRide()
            } label: {
                Text("Post ride")
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(brandGreen)
                    .clipShape(Capsule())
            }
            .disabled(!canPost)
            .opacity(canPost ? 1 : 0.5)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color("Canvas Off-White").ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .alert("Ride posted!", isPresented: $showConfirmation) {
            Button("OK") { dismiss() }
        } message: {
            Text("Your ride to \(toLocation) was saved.")
        }
    }

    private func postRide() {
        let ride = Ride(
            from: fromLocation,
            to: toLocation,
            pickupSpot: pickupSpot,
            startTime: startTime,
            isPaid: isPaid,
            price: isPaid ? price : 0,
            seats: seats
        )
        store.add(ride)
        showConfirmation = true
    }
}

#Preview {
    PostARideView()
        .environment(RideStore())
}

#Preview("Back button test") {
    NavigationStack {
        NavigationLink("Open Post a ride") {
            PostARideView()
        }
    }
    .environment(RideStore())
}
