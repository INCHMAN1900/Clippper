//
//  ClippperApp.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/8.
//
import SwiftUI

@main
struct ClippperApp: App {
    @NSApplicationDelegateAdaptor(ClippperAppDelegate.self) var appDelegate
    @StateObject private var shortcutsManagerState = ShortcutsManagerState()
    @StateObject private var storage = Storage.shared

    @AppStorage(Constants.showMenubarIconKey) private var showMenubarIcon = true

    var body: some Scene {
        Settings {
            SettingView()
                .environment(\.locale, storage.locale)
        }

        MenuBarExtra(
            isInserted: $showMenubarIcon,
            content: {
                MenubarView()
                    .environmentObject(appDelegate)
                    .environment(\.locale, storage.locale)
            },
            label: {
                Image("StatusIcon", bundle: nil)
            }
        )
    }
}
