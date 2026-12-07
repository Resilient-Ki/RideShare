//
//  FormSection.swift
//  Untitled Project
//
//  Created by Kiki Boston on 12/2/26.
//
import SwiftUI

struct FormSection<Content: View>: View {
    let title: String
    let content: Content

    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
            content
        }
    }
}

extension View {
    func card() -> some View {
        self
            .padding()
            .background(Color("Surface White"))
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
