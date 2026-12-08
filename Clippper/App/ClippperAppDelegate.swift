//
//  ClippperAppDelegate.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/8.
//
import Foundation
import SwiftUI

class ClippperAppDelegate: NSObject, NSApplicationDelegate, ObservableObject {
    var layoutManager = LayoutManager.shared
    var launchLayoutManager = LaunchLayoutManager.shared
    var storage = Storage.shared

    public static var instance: ClippperAppDelegate?

    var a11yTimer: Timer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        ClippperAppDelegate.instance = self

        ShortcutsSlotManager.shared.initWorkflowShortcuts()

        checkAccessibilitySetting()

        NotificationCenter.default.addObserver(forName: NSWindow.willCloseNotification, object: nil, queue: nil) {
            notification in
            guard let window = notification.object as? NSWindow else { return }
            if window.frame.origin == .zero { return }
            let windows = NSApplication.shared.windows
                .filter({
                    $0.toolbar?.items != nil || $0.isKind(of: WelcomeWindowController.WelcomeWindow.self)
                })
                .filter({ $0 != window })
            if windows.first(where: { $0.isVisible }) != nil {
                return
            }
            NSApplication.shared.setActivationPolicy(.accessory)
        }

        #if DEBUG
            showPane(pane: .general)
        #endif
    }

    func applicationWillTerminate(_ notification: Notification) {
        a11yTimer?.invalidate()
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        showPane()
        return true
    }

    func showPane(pane: SettingTab? = nil) {
        NSApplication.shared.setActivationPolicy(.regular)
        openSettings()
        if let pane {
            DispatchQueue.main.async {
                NotificationCenter.default.post(name: .openSettingTab, object: nil, userInfo: ["tab": pane])
            }
        }
    }

    func openSettings() {
        guard !NSApp.windows.contains(where: { $0.toolbar?.items != nil }) else {
            orderFrontSettings()
            return
        }

        let eventSource = CGEventSource(stateID: .hidSystemState)
        let keyCommand = CGEvent(keyboardEventSource: eventSource, virtualKey: CGKeyCode.kVK_ANSI_Comma, keyDown: true)
        guard let keyCommand else { return }

        keyCommand.flags = .maskCommand
        let event = NSEvent(cgEvent: keyCommand)
        guard let event else { return }

        NSApp.sendEvent(event)

        self.orderFrontSettings()
    }

    func orderFrontSettings() {
        if let window = NSApp.windows.first(where: { $0.toolbar?.items != nil }) {
            Utils.orderFrontWindow(window: window)
        }
    }

    func checkAccessibilitySetting() {
        if Utils.checkAccessibility() {
            checkWelcome()
            return
        }

        setA11yTimer()

        let modal = NSAlert()
        let bundle = Storage.shared.localizedBundle
        modal.messageText = String(localized: "Accessibility permission required", bundle: bundle)
        modal.informativeText = String(
            localized: "To control window size and position, Clippper requires permission to use Accessibility APIs",
            bundle: bundle
        )
        modal.addButton(withTitle: String(localized: "Open Accessibility Settings", bundle: bundle))
        modal.addButton(withTitle: String(localized: "Quit", bundle: bundle))
        if modal.runModal() == .alertFirstButtonReturn {
            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
                NSWorkspace.shared.open(url)
            }
        } else {
            NSApplication.shared.terminate(nil)
        }
    }

    func setA11yTimer() {
        a11yTimer = Timer.scheduledTimer(
            withTimeInterval: 0.5, repeats: true,
            block: { timer in
                if Utils.checkAccessibility() {
                    self.a11yTimer?.invalidate()
                    self.checkWelcome()
                }
            })
    }

    func checkWelcome() {
        if !UserDefaults.standard.bool(forKey: Constants.firstLaunchKey) {
            WelcomeWindowController.shared.show()
            UserDefaults.standard.set(true, forKey: Constants.firstLaunchKey)
        }
    }
}
