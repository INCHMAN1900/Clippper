//
//  ApplicationItemView.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/26.
//
import SwiftUI

struct ApplicationItemView: View {
    var identifier: String

    var body: some View {
        HStack {
            HStack {
                if let icon = ApplicationItem.getIcon(identifier: identifier) {
                    Image(nsImage: icon)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: "gear")
                        .resizable()
                        .scaledToFit()
                }
            }
            .frame(width: 20, height: 20)
            Text(ApplicationItem.getApplicationName(identifier: identifier))
        }
    }
}
