//
//  ViewModifiers.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/23.
//
import SwiftUI

struct OnChangeCompatible<V: Equatable>: ViewModifier {
    var of: V
    var perform: () -> Void

    func body(content: Content) -> some View {
        if #available(macOS 14.0, *) {
            content
                .onChange(of: of, perform)
        } else {
            content
                .onChange(
                    of: of,
                    perform: { _ in
                        perform()
                    })
        }
    }
}

extension View {
    func onChangeCompatible<V: Equatable>(of value: V, perform action: @escaping () -> Void) -> some View {
        modifier(OnChangeCompatible(of: value, perform: action))
    }
}
