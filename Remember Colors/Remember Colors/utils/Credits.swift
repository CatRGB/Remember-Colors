//
//  Credits.swift
//  Remember Colors
//
//  Created by Josi Salehi on 29.04.25.
//

import SwiftUI

struct Credits: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    VStack(spacing: 8) {
                        Text("🐉")
                            .font(.largeTitle)
                            .accessibilityHidden(true)
                        Text("Remember Colors")
                            .font(.largeTitle.bold())
                    }
                    .multilineTextAlignment(.center)

                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Entwicklung & Design")
                                .font(.headline)
                                .accessibilityAddTraits(.isHeader)
                            Text("Josi Salehi")
                        }
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Danke fürs Testen!")
                                .font(.headline)
                                .accessibilityAddTraits(.isHeader)
                            Text("Meiner Familie und Meinen Freunde")
                        }
                        Text("Und danke an den Tee ☕ und meine Geduld.")
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: 430, alignment: .leading)
                    .padding(20)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
                }
                .frame(maxWidth: .infinity)
                .padding(24)
            }
            .navigationTitle("Credits")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    Credits()
}
