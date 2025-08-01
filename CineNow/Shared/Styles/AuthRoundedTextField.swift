//
//  AuthRoundedTextField.swift
//  CineNow
//
//  Created by tarek ahmed on 16/07/2025.
//

import Foundation
import SwiftUI

struct AuthRoundedTextField: TextFieldStyle {
    let leadingIcon: String
    let trailingIcon: String?
    let isSecure: Bool
    let onTrailingIconTap: (() -> Void)?
    
    init(
        leadingIcon: String,
        trailingIcon: String? = nil,
        isSecure: Bool = false,
        onTrailingIconTap: (() -> Void)? = nil
    ) {
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.isSecure = isSecure
        self.onTrailingIconTap = onTrailingIconTap
    }
    
    func _body(configuration: TextField<Self._Label>) -> some View {
        HStack(spacing: 12) {
            // Leading icon
            Image(systemName: leadingIcon)
                .foregroundColor(.secondary)
                .frame(width: 20, height: 20)
            
            // Text field
            configuration
                .textFieldStyle(PlainTextFieldStyle())
            
            // Trailing icon (if provided)
            if let trailingIcon = trailingIcon {
                Button(action: {
                    onTrailingIconTap?()
                }) {
                    Image(systemName: trailingIcon)
                        .foregroundColor(.secondary)
                        .frame(width: 20, height: 20)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
}
