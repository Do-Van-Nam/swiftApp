//
//  PrimaryButton.swift
//  learnSwiftApp
//
//  Created by Ringme on 3/10/25.
//

import Foundation
import SwiftUI

struct PrimaryButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color.accent)
            .foregroundColor(.white)
            .cornerRadius(8)
            .shadow(radius: 2)
    }
}

extension View {
    func primaryButton() -> some View {
        self.modifier(PrimaryButtonStyle())
    }
}
