import KeyboardShortcuts
//
//  Shortcuts.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/14.
//
import SwiftUI

struct ShortcutsLabel: View {
    var title: LocalizedStringKey

    var body: some View {
        Text(title)
            .foregroundStyle(.secondary)
            .fontWeight(.medium)
            .frame(alignment: .leading)
    }
}

struct ShortcutsRow: View {
    var title: LocalizedStringKey?
    var customTitle: String?
    var name: KeyboardShortcuts.Name
    var hint: (() -> any View)?
    var onChange: ((KeyboardShortcuts.Shortcut?) -> Void)? = nil

    private let hintWidth: CGFloat = 140

    var body: some View {
        HStack {
            if let title {
                KeyboardShortcuts.Recorder(title, name: name) { shortcut in
                    onChange?(shortcut)
                }
                .frame(width: 300, alignment: .trailing)
                .padding(.leading, 20)
            } else if let customTitle {
                KeyboardShortcuts.Recorder(customTitle, name: name) { shortcut in
                    onChange?(shortcut)
                }
                .frame(width: 300, alignment: .trailing)
                .padding(.leading, 20)
            }
            if let hint {
                AnyView(hint())
                    .frame(width: hintWidth, alignment: .leading)
            } else {
                HStack {}.frame(width: hintWidth)
            }
        }
        .padding(.vertical, 2)
    }
}

struct ShortcutsSection<Content: View>: View {
    var label: LocalizedStringKey
    var content: () -> Content
    var hasOptions = false
    var onOptionsClick: (() -> Void)? = nil

    var body: some View {
        ZStack(alignment: .top) {
            HStack {
                ShortcutsLabel(title: label)
                if hasOptions {
                    IconButton(icon: "slider.horizontal.3", onClick: { onOptionsClick?() })
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            .padding(.leading, 24)
            .padding(.top, 2)
            content()
        }
    }
}

struct ShortcutsDivider: View {
    var body: some View {
        Divider()
            .padding(.horizontal, 24)
    }
}

struct OtherOptions: View {
    @StateObject private var storage = Storage.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Use Exact Center")
                Spacer()
                Toggle(isOn: $storage.useExactCenter, label: { Text("") })
                    .controlSize(.mini)
            }
            HStack {
                Text("Place windows at the exact center of the screen")
                    .foregroundStyle(.secondary)
                    .font(.system(size: 12))
            }
        }
        .padding(20)
        .toggleStyle(.switch)
        .frame(width: 390)
    }
}

struct Shortcuts: View {
    let spacing: CGFloat = 4

    @StateObject var storage = Storage.shared
    @AppStorage(Constants.quickActionsKey) var actions = Constants.quickActionsDefaults

    @State private var showOtherOptionSheet = false

    var body: some View {
        VStack(spacing: 16) {
            ShortcutsSection(
                label: "Clip",
                content: {
                    VStack(spacing: spacing) {
                        ShortcutsRow(title: "Up", name: .clipUp)
                        ShortcutsRow(title: "Down", name: .clipDown)
                        ShortcutsRow(title: "Left", name: .clipLeft)
                        ShortcutsRow(title: "Right", name: .clipRight)
                    }
                })
            ShortcutsDivider()
            ShortcutsSection(
                label: "Move",
                content: {
                    VStack(spacing: spacing) {
                        ShortcutsRow(title: "Upward", name: .moveUp)
                        ShortcutsRow(title: "Downward", name: .moveDown)
                        ShortcutsRow(title: "Leftward", name: .moveLeft)
                        ShortcutsRow(title: "Rightward", name: .moveRight)
                    }
                })
            ShortcutsDivider()
            ShortcutsSection(
                label: "Display",
                content: {
                    VStack(spacing: spacing) {
                        ShortcutsRow(title: "Previous Screen", name: .moveToPreviousScreen)
                        ShortcutsRow(title: "Next Screen", name: .moveToNextScreen)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                })
            ShortcutsDivider()
            ShortcutsSection(
                label: "Space",
                content: {
                    VStack(spacing: spacing) {
                        ShortcutsRow(title: "Previous Space", name: .moveToPreviousSpace)
                        ShortcutsRow(title: "Next Space", name: .moveToNextSpace)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                })
            ShortcutsDivider()
            ShortcutsSection(
                label: "Other",
                content: {
                    VStack(spacing: spacing) {
                        ShortcutsRow(title: "Maximize", name: .maximize)
                        ShortcutsRow(title: "Center", name: .center)
                        ShortcutsRow(
                            title: "Pair", name: .pair,
                            hint: {
                                SettingsTooltip(tooltip: "Pair the current window with the last one")
                            })
                        if storage.threeWayPair {
                            ShortcutsRow(
                                title: "Three-way Pair", name: .pairFor3,
                                hint: {
                                    SettingsTooltip(tooltip: "Pair the current window with the last two")
                                })
                        }
                        ShortcutsRow(title: "Restore", name: .restore)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }, hasOptions: true,
                onOptionsClick: {
                    showOtherOptionSheet.toggle()
                }
            )
            .sheet(
                isPresented: $showOtherOptionSheet,
                content: {
                    OtherOptions()
                })
            let boundActions = actions.filter({ ShortcutsSlotManager.shared.hasShortcut(for: $0) })
            if boundActions.count > 0 {
                ShortcutsDivider()
                ShortcutsSection(
                    label: "Actions",
                    content: {
                        VStack(spacing: spacing) {
                            Spacer().frame(height: 20)
                            ForEach(
                                boundActions,
                                content: { action in
                                    ShortcutsRow(
                                        customTitle: action.name,
                                        name: ShortcutsSlotManager.shared.shortcutName(for: action),
                                        onChange: { _ in
                                            ShortcutsSlotManager.shared.syncShortcut(for: action)
                                        }
                                    )
                                })
                        }
                    })
            }
        }
        .padding(.vertical, 12)
    }
}

#Preview {
    Shortcuts()
}
