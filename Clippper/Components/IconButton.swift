//
//  IconButton.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/19.
//
import SwiftUI

struct IconButtonLabel: View {
    var icon: String
    var disabled = false
    var isPressed = false

    @State private var hovered = false

    var body: some View {
        Image(systemName: icon)
            .frame(width: 22, height: 22)
            .opacity(disabled ? 0.4 : (isPressed ? 1.0 : 0.8))
            .background(
                !disabled && hovered
                    ? Color(nsColor: .textColor).opacity(0.1)
                    : Color.clear
            )
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .contentShape(RoundedRectangle(cornerRadius: 4))
            .onHover { hovering in
                hovered = hovering
            }
    }
}

private struct IconButtonStyle: ButtonStyle {
    var icon: String
    var disabled: Bool

    func makeBody(configuration: Configuration) -> some View {
        IconButtonLabel(icon: icon, disabled: disabled, isPressed: configuration.isPressed)
    }
}

struct IconButton: View {
    var icon: String
    var disabled = false
    var onClick: () -> Void

    var body: some View {
        Button(action: onClick) {
            EmptyView()
        }
        .buttonStyle(IconButtonStyle(icon: icon, disabled: disabled))
        .disabled(disabled)
    }
}

struct AddRemoveBar: View {
    var addDisabled = false
    var removeDisabled = false
    var onAdd: (() -> Void)?
    var onRemove: (() -> Void)?

    var body: some View {
        HStack(spacing: 5) {
            IconButton(
                icon: "plus",
                disabled: addDisabled,
                onClick: { onAdd?() }
            )
            Divider()
                .frame(height: 14)
                .padding(0)
            IconButton(
                icon: "minus",
                disabled: removeDisabled,
                onClick: { onRemove?() }
            )
        }
    }
}

#Preview {
    HStack {
        AddRemoveBar()
    }
    .padding(20)
}
