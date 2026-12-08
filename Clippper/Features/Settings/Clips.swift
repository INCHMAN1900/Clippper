//
//  Clip.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/16.
//

import SwiftUI

struct Clip: Codable, Equatable {
    var numerator: Int
    var denominator: Int

    var value: Double {
        return Double(numerator) / Double(denominator)
    }

    func serialize() -> String {
        return numerator.description + "/" + denominator.description
    }
}

struct ScreenClip: Codable {
    var name: String
    var horizontal: [Clip]
    var vertical: [Clip]
}

struct ClipRow: View {
    var label: LocalizedStringKey
    @Binding var values: [Clip]

    @State var selected: Clip?
    @State var isAddPresent = false
    @State var addNumerator = 1
    @State var addDenominator = 2

    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 12))
                .fontWeight(.medium)
                .foregroundStyle(.gray)
                .frame(width: 90, alignment: .leading)
            ScrollView(.horizontal) {
                HStack {
                    ForEach(
                        values, id: \.value,
                        content: { v in
                            Text(v.serialize())
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .monospacedDigit()
                                .background(
                                    selected == v ? Color.primary.opacity(0.1) : .clear
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                                .onTapGesture {
                                    if selected == v {
                                        selected = nil
                                    } else {
                                        selected = v
                                    }
                                }
                                .contextMenu(menuItems: {
                                    Button(
                                        action: {
                                            remove(item: v)
                                        },
                                        label: {
                                            Text("Delete")
                                        })
                                })
                            if let index = values.firstIndex(of: v) {
                                if index != values.count - 1 {
                                    Divider()
                                        .frame(height: 16)
                                        .padding(0)
                                }
                            }
                        })
                }
            }
            .scrollIndicators(.hidden)
            AddRemoveBar(
                removeDisabled: selected == nil,
                onAdd: {
                    showAddSheet()
                },
                onRemove: {
                    if selected == nil {
                        return
                    }
                    remove()
                }
            )
            .sheet(
                isPresented: $isAddPresent,
                content: {
                    VStack {
                        VStack {
                            HStack {
                                Text("Numerator")
                                Spacer()
                                Picker(
                                    selection: $addNumerator,
                                    content: {
                                        ForEach(
                                            1..<17,
                                            content: { v in
                                                Text(v.description).tag(v)
                                            })
                                    },
                                    label: {
                                        EmptyView()
                                    })
                            }

                            HStack {
                                Text("Denominator")
                                Spacer()
                                Picker(
                                    selection: $addDenominator,
                                    content: {
                                        ForEach(
                                            1..<17,
                                            content: { v in
                                                Text(v.description).tag(v)
                                            })
                                    },
                                    label: {
                                        EmptyView()
                                    })
                            }
                        }
                        .frame(width: 200)

                        HStack {
                            Button(
                                action: {
                                    isAddPresent.toggle()
                                },
                                label: {
                                    Text("Cancel")
                                }
                            )
                            .keyboardShortcut(.escape, modifiers: [])

                            Spacer()

                            Button(
                                action: {
                                    if add() {
                                        isAddPresent.toggle()
                                    }
                                },
                                label: {
                                    Text("Confirm")
                                }
                            )
                            .keyboardShortcut(.return, modifiers: [])
                        }
                        .padding(.top, 12)
                    }
                    .scaledToFit()
                    .padding(12)
                })
        }
    }

    func showAddSheet() {
        if values.count >= 6 {
            let promptKey = "ClipSetGapMoreThan6"
            if !UserDefaults.standard.bool(forKey: promptKey) {
                Utils.makeAlert(message: String(localized: "The recommendation is to not exceed 6 sizes", bundle: Storage.shared.localizedBundle))
                UserDefaults.standard.set(true, forKey: promptKey)
            }

        }
        isAddPresent = true
        addNumerator = 1
        addDenominator = 2
    }

    func add() -> Bool {
        if addNumerator > addDenominator {
            Utils.makeAlert(message: String(localized: "Clip value should be between 0-1", bundle: Storage.shared.localizedBundle))
            return false
        }
        let newOne = Clip(numerator: addNumerator, denominator: addDenominator)
        let isExist = values.contains(newOne)
        if isExist {
            Utils.makeAlert(message: String(localized: "Clip value already exists", bundle: Storage.shared.localizedBundle))
            return false
        }
        if values.first(where: { $0.value == newOne.value }) != nil {
            Utils.makeAlert(message: String(localized: "Clip value already exists", bundle: Storage.shared.localizedBundle))
            return false
        }
        values.append(newOne)
        values.sort(by: { $0.value > $1.value })
        return true
    }

    func remove() {
        if values.count == 1 {
            Utils.makeAlert(message: String(localized: "At least one clip must be retained", bundle: Storage.shared.localizedBundle))
            return
        }
        if let selected {
            remove(item: selected)
        }
    }

    func remove(item: Clip) {
        if let index = values.firstIndex(of: item) {
            values.remove(at: index)
            self.selected = nil
        }
    }
}

struct ClipTitle: View {
    var title: String
    var remove: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 14))
                .fontWeight(.medium)
            Spacer()
            if let remove {
                IconButton(
                    icon: "trash",
                    onClick: {
                        remove()
                    })
            }
        }
        .padding(.bottom, 4)
    }
}

struct Clips: View {
    @AppStorage(Constants.clipHorizontalKey) var horizontals = Constants.clipHorizontalDefaults
    @AppStorage(Constants.clipVerticalKey) var verticals = Constants.clipVerticalDefaults
    @AppStorage(Constants.clipScreenClipsKey) var screenClips = Constants.clipScreenClipsDefaults

    var body: some View {
        VStack {
            Text("Window size will cycle through clips when pressing shortcuts repeatedly")
                .foregroundStyle(.secondary)
                .font(.system(size: 12))
                .padding(.bottom, 8)
            VStack(spacing: 12) {
                if screenClips.count > 0 {
                    ClipTitle(title: "Default Clips")
                }
                ClipRow(label: "Horizontal", values: $horizontals)
                ClipRow(label: "Vertical", values: $verticals)
            }
            if screenClips.count > 0 {
                Divider()
                    .padding(.vertical, 16)
            }
            ForEach(
                $screenClips, id: \.name,
                content: { screenClip in
                    VStack(spacing: 12) {
                        ClipTitle(
                            title: screenClip.name.wrappedValue,
                            remove: {
                                removeScreenClip(name: screenClip.name.wrappedValue)
                            })
                        ClipRow(label: "Horizontal", values: screenClip.horizontal)
                        ClipRow(label: "Vertical", values: screenClip.vertical)
                    }
                    if let index = screenClips.firstIndex(where: { $0.name == screenClip.name.wrappedValue }),
                        index != screenClips.count - 1
                    {
                        Divider()
                            .padding(.vertical, 16)
                    }
                })
            HStack {
                SettingsTooltip(
                    tooltip: "If there is no specific configuration for current screen, default clips will be used.")

                Spacer()
                Menu(
                    content: {
                        let screens = NSScreen.screens
                        ForEach(
                            screens, id: \.localizedName,
                            content: { screen in
                                Button(
                                    action: {
                                        createScreenClip(screen: screen)
                                    },
                                    label: {
                                        Text(screen.localizedName)
                                    })
                            })
                    },
                    label: {
                        Text("Create Clips for Display")
                    }
                )
                .scaledToFit()
            }
            .padding(.top, 16)
        }
    }

    func createScreenClip(screen: NSScreen) {
        if screenClips.first(where: { $0.name == screen.localizedName }) != nil {
            Utils.makeAlert(
                message: String(localized: "Configuration for screen(\(screen.localizedName)) already exists", bundle: Storage.shared.localizedBundle))
            return
        }
        let newScreenClips = ScreenClip(
            name: screen.localizedName,
            horizontal: Constants.clipHorizontalDefaults,
            vertical: Constants.clipVerticalDefaults
        )
        screenClips.append(newScreenClips)
    }

    func removeScreenClip(name: String) {
        guard screenClips.first(where: { $0.name == name }) != nil else { return }
        let alert = NSAlert()
        let bundle = Storage.shared.localizedBundle
        alert.messageText = String(localized: "Are you sure to delete configuration for \(name)?", bundle: bundle)
        alert.informativeText = String(localized: "After deletion, the display will use default clips", bundle: bundle)
        alert.addButton(withTitle: String(localized: "Confirm", bundle: bundle))
        alert.addButton(withTitle: String(localized: "Cancel", bundle: bundle))
        switch alert.runModal() {
        case .alertFirstButtonReturn:
            alert.window.close()
            DispatchQueue.main.async {
                self.screenClips.removeAll(where: { $0.name == name })
            }
        default:
            break
        }
    }
}

#Preview {
    Clips()
}
