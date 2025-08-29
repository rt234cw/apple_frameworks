//
//  CloseButtonModifier.swift
//  apple-frameworks
//
//  Created by Chen on 2025/8/29.
//

import SwiftUI

struct CloseButtonModifier: ViewModifier {
    @Environment(\.dismiss) var dismiss
    func body(content:Content) -> some View {
        content
            .toolbar {
                ToolbarItem (placement: .topBarTrailing) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
    }
}

extension View {
    func withCloseButton() -> some View {
        self.modifier(CloseButtonModifier())
    }
}
