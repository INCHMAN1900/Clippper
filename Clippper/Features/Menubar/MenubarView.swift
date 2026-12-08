import KeyboardShortcuts
//
//  MenubarView.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/8.
//
import SwiftUI

struct MenubarView: View {
    @EnvironmentObject var appDelegate: ClippperAppDelegate
    @StateObject var storage = Storage.shared
    @AppStorage(Constants.clipExcludeKey) var excludes = Constants.clipExcludeDefaults

    @State private var forceRefreshId = 0

    var body: some View {
        VStack {
            if storage.showClipInMenubar {
                MenubarClips()
                    .id(forceRefreshId)
                Divider()
            }
            if storage.showActionsInMenubar {
                MenubarActions()
                    .id(forceRefreshId)
                Divider()
            }
            if !storage.showClipInMenubar && !storage.showActionsInMenubar {
                Button(
                    action: {
                        ClippperAppDelegate.instance?.showPane()
                    },
                    label: {
                        Text("Settings")
                    }
                )
                .keyboardShortcut(",", modifiers: .command)
            }
            Divider()

            if let current = storage.currentApp,
                let identifier = storage.currentAppIdentifier
            {
                if let index = excludes.firstIndex(of: identifier) {
                    Button(
                        action: {
                            excludes.remove(at: index)
                        },
                        label: {
                            Text("Cancel ignore \(current)")
                        })
                } else {
                    Button(
                        action: {
                            excludes.append(identifier)
                        },
                        label: {
                            Text("Ignore \(current)")
                        })
                }
                Divider()
            }

            if storage.showClipInMenubar || storage.showActionsInMenubar {
                Button(
                    action: {
                        ClippperAppDelegate.instance?.showPane()
                    },
                    label: {
                        Text("Settings")
                    }
                )
                .keyboardShortcut(",", modifiers: .command)
            }
            if let version = Utils.getCurrentVersion() {
                Text("Current version \(version)")
                    .font(.system(size: 11))
                Button(
                    action: {
                        if let url = URL(string: Constants.releasesURL) {
                            NSWorkspace.shared.open(url)
                        }
                    },
                    label: {
                        Text("Check for Updates")
                    })
            }

            Button(
                action: {
                    ClippperAppDelegate.instance?.showPane(pane: .about)
                },
                label: {
                    Text("About")
                })

            Button(
                action: {
                    NSApplication.shared.terminate(nil)
                },
                label: {
                    Text("Quit")
                }
            )
            .keyboardShortcut("Q")
        }
        .onReceive(
            NotificationCenter.default.publisher(for: Notification.Name("KeyboardShortcuts_shortcutByNameDidChange"))
        ) { _ in
            forceRefreshId += 1
        }
    }
}

#Preview {
    MenubarView()
}
