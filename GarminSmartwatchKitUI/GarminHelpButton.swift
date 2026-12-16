//
//  GarminHelpButton.swift
//  GarminSmartwatchKitUI
//

import SwiftUI

/// A question-mark button next to a section header, opening a popover with more than
/// the footer has room for.
struct GarminHelpButton: View {
    let title: String
    let text: String

    @State private var isPresented = false

    var body: some View {
        Button {
            isPresented = true
        } label: {
            Image(systemName: "questionmark.circle")
        }
        .buttonStyle(.borderless)
        .accessibilityLabel(LocalizedString("More information", comment: "Garmin settings: help button accessibility label"))
        .popover(isPresented: $isPresented) {
            NavigationStack {
                ScrollView {
                    Text(text)
                        .font(.body)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button(LocalizedString("Done", comment: "Garmin settings: close the help popover")) {
                            isPresented = false
                        }
                    }
                }
            }
            .presentationDetents([.medium, .large])
            .frame(idealWidth: 320, idealHeight: 380)
        }
    }
}

/// A section header with a help button, spaced the way a header and a trailing
/// control usually are.
struct GarminSectionHeader: View {
    let title: String
    let helpTitle: String
    let helpText: String

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            GarminHelpButton(title: helpTitle, text: helpText)
                // The header text is already small and uppercase; keep the button from inheriting that.
                .textCase(nil)
                .font(.body)
        }
    }
}
