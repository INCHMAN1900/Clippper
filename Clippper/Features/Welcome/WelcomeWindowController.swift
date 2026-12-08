//
//  WelcomeWindowController.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/22.
//
import Foundation
import SwiftUI

class WelcomeWindowController: NSWindowController {
    class WelcomeWindow: NSWindow {}

    override init(window: NSWindow?) {
        fatalError("Please use init() instead")
    }
    required init?(coder: NSCoder) {
        fatalError("Please use init() instead")
    }

    public static let shared = WelcomeWindowController()

    private init() {
        let hostingController = NSHostingController(rootView: Welcome())
        let window = WelcomeWindow(
            contentRect: NSRect(origin: .zero, size: hostingController.view.fittingSize),
            styleMask: [.titled, .closable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.isMovableByWindowBackground = true
        window.contentViewController = hostingController
        window.standardWindowButton(.zoomButton)?.isEnabled = false
        super.init(window: window)
    }

    public func show() {
        NSApplication.shared.setActivationPolicy(.regular)
        if let window {
            window.layoutIfNeeded()
            window.center()
            Utils.orderFrontWindow(window: window)
        }
    }
}
