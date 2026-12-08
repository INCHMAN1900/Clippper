//
//  RingWindowController.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/24.
//
import Foundation
import SwiftUI

final class Panel: NSPanel, NSWindowDelegate {
    init() {
        super.init(
            contentRect: .zero,
            styleMask: [.nonactivatingPanel, .titled, .fullSizeContentView, .resizable],
            backing: .buffered,
            defer: false
        )

        self.hasShadow = true
        self.level = .floating
        self.collectionBehavior.insert(.fullScreenAuxiliary)
        self.collectionBehavior.insert(.canJoinAllSpaces)
        self.titleVisibility = .hidden
        self.titlebarAppearsTransparent = true
        self.isMovableByWindowBackground = false
        self.isReleasedWhenClosed = false
        self.isOpaque = false
        self.delegate = self
        self.standardWindowButton(.closeButton)?.isHidden = true
        self.standardWindowButton(.miniaturizeButton)?.isHidden = true
        self.standardWindowButton(.zoomButton)?.isHidden = true

        self.contentViewController = NSHostingController(rootView: QuickActionListOperator(window: self))
    }

    override var canBecomeKey: Bool {
        return true
    }

    override var canBecomeMain: Bool {
        return true
    }

    func windowDidResignKey(_ notification: Notification) {
        QuickActionWindowController.shared.hideWindow()
    }

    func windowDidResize(_ notification: Notification) {
        moveToCenter()
    }

    func moveToCenter() {
        var screen: NSScreen?
        switch Storage.shared.quickActionShowScreenOn {
        case .mouseScreen:
            screen = findScreen()
        case .activeScreen:
            screen = NSScreen.main
        case .primaryScreen:
            screen = NSScreen.screens.first
        }
        guard let screen else {
            center()
            return
        }
        let visibleFrame = screen.visibleFrame
        let originX = visibleFrame.origin.x + (visibleFrame.width - frame.width) / 2
        let originY = visibleFrame.origin.y + (visibleFrame.height - frame.height) * 2 / 3
        setFrameOrigin(NSPoint(x: originX, y: originY))
    }

    func findScreen() -> NSScreen? {
        let mouseLocation = NSEvent.mouseLocation
        return NSScreen.screens.first(where: { screen in
            let size = screen.frame.size
            let origin = screen.frame.origin
            return origin.x <= mouseLocation.x && size.width + origin.x >= mouseLocation.x
                && origin.y <= mouseLocation.y && origin.y + size.height >= mouseLocation.y
        })
    }
}

class QuickActionWindowController: NSWindowController {
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public static let shared = QuickActionWindowController()

    private let panel: Panel

    private var element: AXUIElement?
    private var screen: NSScreen?

    @AppStorage(Constants.quickActionsKey) var actions = Constants.quickActionsDefaults

    private init() {
        panel = Panel()
        super.init(window: panel)
    }

    public func showup() {
        preAction()
        showWindow(nil)
        panel.moveToCenter()
        panel.makeKeyAndOrderFront(nil)
    }

    public func hideWindow() {
        if panel.isVisible {
            panel.close()
        }
        QuickActionListOperatorState.shared.visible = false
    }

    func preAction() {
        element = AXUtils.getFocusedWindow()
        screen = NSScreen.main
        QuickActionListOperatorState.shared.visible = true
    }

    func invoke(action: QuickAction.Action? = nil) {
        if !self.panel.isVisible {
            return
        }
        self.hideWindow()
        if let action, let element {
            QuickAction.shared.invoke(action: action, actionContext: .init(element: element, screen: screen))
        }
    }
}
