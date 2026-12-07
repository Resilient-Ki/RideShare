//
//  LocationFieldView.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/1/26.
//

import SwiftUI

let brandGreen = Color ("Forest Charcoal")

struct LocationField: View {
    let label: String
    let place: String
    var isFromField = false
    
    var body:some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
          //FROM
            HStack{
                Image(systemName: isFromField ? "circle" : "circle.fill")
                    .font(.caption2)
                Text(place)
                    .fontWeight(.semibold)
                Spacer()
                if isFromField {
                    Text("Your Lcation")
                        .font(.caption)
                } else {
                    Image(systemName: "chevron.right")
                }
            }
            .foregroundStyle(brandGreen)
            .padding()
            .background(isFromField ? Color("Soft Mint") : Color("Surface White"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
}
#Preview {
    LocationField(label:"FROM", place: "Hamtrack", isFromField: true)
}
