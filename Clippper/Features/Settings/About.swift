//
//  About.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/11.
//
import SwiftUI

struct About: View {
    @State var startYear = 2024
    @State var currentYear: Int? = nil
    @State var yearString = "2024"

    var body: some View {
        VStack {
            VStack(spacing: 2) {
                Image("AppIconImage", bundle: nil)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 96, height: 96)

                Text("Clippper")
                    .font(.system(size: 22))
                    .fontWeight(.semibold)
                    .padding(.vertical, 4)

                HStack(alignment: .center, spacing: 2) {
                    Text("Version")
                    Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "$VERSION")
                }
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
                .padding(.top, 4)
            }

            Text("Copyright © \(yearString) INCHMAN1900. All rights reserved.")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
                .padding(.top, 16)
                .padding(.bottom, 8)

            HStack {
                Button(
                    action: {
                        if let url = URL(string: Constants.productURL) {
                            NSWorkspace.shared.open(url)
                        }
                    },
                    label: {
                        Text("Website")
                    })
                Spacer()
                Button(
                    action: {
                        if let url = URL(string: Constants.issuesURL) {
                            NSWorkspace.shared.open(url)
                        }
                    },
                    label: {
                        Text("Feedback")
                    })
                if let url = URL(string: Constants.productURL) {
                    ShareLink(
                        item: url,
                        label: {
                            Text("Share")
                        })
                }

            }
        }
        .padding(.top, 12)
        .padding(.horizontal, -4)
        .onAppear {
            currentYear = Calendar.current.component(.year, from: Date())
            if let currentYear,
                currentYear != startYear
            {
                yearString = "\(startYear)-\(currentYear)"
            } else {
                yearString = "\(startYear)"
            }
        }
    }
}

#Preview {
    About()
}
