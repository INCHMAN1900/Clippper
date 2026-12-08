//
//  Experimental.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/22.
//
import SwiftUI

struct Advanced: View {
    @StateObject var storage = Storage.shared

    var body: some View {
        HStack {
            Text("⚠️ These functionalities are not stable, and may not work in some scenarios")
                .foregroundStyle(.secondary)
                .font(.system(size: 12))
        }
        .padding(.bottom, 8)

        SettingsRowView(
            label: {
                Text("Smart Pair Mode:")
            },
            control: {
                HStack {
                    Toggle(isOn: $storage.smartPairMode, label: {})
                    Spacer()
                    SettingsTooltip(content: {
                        Text(
                            "When enabled, only two edges of the 1st window need to be adjacent to the screen edges for pair mode to work."
                        )
                    })
                }
            })
        SettingsRowView(
            label: {
                Text("Smart Pair Mode Sizing:")
            },
            control: {
                HStack {
                    Picker(
                        selection: $storage.smartPairModeSizing,
                        content: {
                            ForEach(
                                SmartPairModeSizing.allCases, id: \.self,
                                content: { sizing in
                                    Text(sizing.getLabel())
                                })
                        }, label: {}
                    )
                    .disabled(!storage.smartPairMode)
                    Spacer()
                    SettingsTooltip {
                        VStack(alignment: .leading) {
                            Text(
                                "The size of the 2nd window on corresponding direction since there is not enough information for Clippper to decide the size for it."
                            )
                            Divider()
                            Text(
                                "«Maximize» means the 2nd window will expand its size, while «Match the 1st window» means Clippper will match the size of the 2nd window with the 1st one."
                            )
                        }
                        .lineSpacing(4)
                        .frame(width: 480)
                    }
                }
            })
        SettingsRowView(
            label: {
                Text("Pair Window Lock:")
            },
            control: {
                Toggle(
                    isOn: $storage.pairWindowLock,
                    label: {
                        Text("Resize paired windows automatically.")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 11.5))
                            .padding(.leading, 2)
                    })
            })

        SettingsRowView(
            label: {
                Text("Three-way Pair:")
            },
            control: {
                Toggle(
                    isOn: $storage.threeWayPair,
                    label: {
                        if storage.threeWayPair {
                            Text("You can now set shortcut in Shortcuts.")
                                .foregroundStyle(.secondary)
                                .font(.system(size: 11.5))
                                .padding(.leading, 2)
                        } else {
                            Text("Pair the current window with the last two.")
                                .foregroundStyle(.secondary)
                                .font(.system(size: 11.5))
                                .padding(.leading, 2)
                        }
                    })
            })
    }
}

#Preview {
    Advanced()
}
