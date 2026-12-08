//
//  PlaceholderView.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/24.
//
import SwiftUI

struct PlaceholderView: View {
    var text: LocalizedStringKey = ""

    var body: some View {
        HStack {
            Text(text)
                .foregroundStyle(.gray)
        }
        .padding(.vertical, 48)
    }
}

#Preview {
    PlaceholderView()
}
