//
//  LayoutListener.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/11.
//
import Foundation
import SwiftUI

class LayoutListener {
    struct LayoutRecord {
        var action: LayoutManager.OperationType?
        var frame: NSRect?
        var originalFrame: NSRect?
    }

    public static var shared = LayoutListener()

    @AppStorage(Constants.clipExcludeKey) var ignoredApps: [String] = Constants.clipExcludeDefaults

    var observers: [pid_t: AXObserver]
    var last2layout: NSRect?
    var last1Layout: NSRect?
    var currentLayout: NSRect?
    var lastScreen: NSScreen?
    var currentScreen: NSScreen?
    var minSizeForCurrentWindow: NSSize?

    var lastWindowId: CGWindowID?
    var currentWindowId: CGWindowID?

    var pairs: [CGWindowID: CGWindowID] = [:]
    var windowIdToElement: [CGWindowID: AXUIElement] = [:]
    var windowIdToPid: [CGWindowID: pid_t] = [:]

    var layoutRecords: [CGWindowID: LayoutRecord] = [:]

    private init() {
        observers = [:]
        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(onAppActivated), name: NSWorkspace.didActivateApplicationNotification,
            object: NSWorkspace.shared)
        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(onAppTerminated), name: NSWorkspace.didTerminateApplicationNotification,
            object: NSWorkspace.shared)
    }

    @objc
    func onAppActivated(notification: Notification) {
        if let application = notification.userInfo?["NSWorkspaceApplicationKey"] as? NSRunningApplication {
            guard let bundleIdentifier = application.bundleIdentifier else {
                return
            }
            if ignoredApps.contains(bundleIdentifier) {
                return
            }
            registerApplicationEvents(application: application)
            onWindowSwitched()
        }
    }

    @objc
    func onAppTerminated(notification: Notification) {
        guard let application = notification.userInfo?["NSWorkspaceApplicationKey"] as? NSRunningApplication else {
            return
        }
        let pid = application.processIdentifier
        if observers.keys.contains(pid) {
            CFRunLoopRemoveSource(CFRunLoopGetCurrent(), AXObserverGetRunLoopSource(observers[pid]!), .defaultMode)
            observers.removeValue(forKey: pid)
        }
        windowIdToPid
            .filter({ $0.value == pid })
            .forEach({ (key, value) in
                windowIdToPid.removeValue(forKey: key)
                windowIdToElement.removeValue(forKey: key)
                breakPair(key)
            })
    }

    func onWindowSwitched() {
        minSizeForCurrentWindow = nil
        guard let focusedWindow = AXUtils.getFocusedWindow() else { return }
        last2layout = last1Layout
        last1Layout = currentLayout
        lastScreen = currentScreen
        currentScreen = NSScreen.main
        updateCurrentLayout()

        lastWindowId = currentWindowId
        currentWindowId = WindowUtil.getWindowId(focusedWindow)
        if let currentWindowId {
            windowIdToElement.updateValue(focusedWindow, forKey: currentWindowId)
            if let pid = WindowUtil.getPid(focusedWindow) {
                windowIdToPid.updateValue(pid, forKey: currentWindowId)
            }
        }
    }

    func setMinSize(_ width: CGFloat?, _ height: CGFloat?) {
        if minSizeForCurrentWindow == nil {
            minSizeForCurrentWindow = CGSize(width: -1e6, height: -1e6)
        }
        if let width {
            minSizeForCurrentWindow?.width = width
        }
        if let height {
            minSizeForCurrentWindow?.height = height
        }
    }

    func updateCurrentLayout() {
        guard let window = AXUtils.getFocusedWindow() else { return }
        let position = AXUtils.getPositionFor(window)
        let size = AXUtils.getSizeFor(window)
        let newLayout = CGRect(x: position.x, y: position.y, width: size.width, height: size.height)
        if newLayout != currentLayout {
            currentLayout = newLayout
        }
    }

    func registerApplicationEvents(application: NSRunningApplication) {
        let pid = application.processIdentifier
        if observers.keys.contains(pid) {
            return
        }
        var observer: AXObserver?
        if AXObserverCreate(
            application.processIdentifier,
            { (observer, element, notification, userData) in
                if QuickActionWindowController.shared.window?.isKeyWindow == true {
                    return
                }
                if notification == "AXWindowResized" as CFString && Storage.shared.pairWindowLock {
                    LayoutListener.shared.onWindowResized(element)
                }
                if notification == "AXWindowResized" as CFString || notification == "AXWindowMoved" as CFString {
                    LayoutListener.shared.updateCurrentLayout()
                }
                if notification == "AXFocusedWindowChanged" as CFString {
                    LayoutListener.shared.onWindowSwitched()
                }
            }, &observer) == .success
        {
            var times = 0
            Timer.scheduledTimer(
                withTimeInterval: 0.1, repeats: true,
                block: { timer in
                    times += 1
                    if self.registerWindowEvents(pid: pid, observer: observer!) {
                        timer.invalidate()
                        CFRunLoopAddSource(
                            CFRunLoopGetCurrent(),
                            AXObserverGetRunLoopSource(observer!),
                            .defaultMode)
                    } else if times > 50 {
                        timer.invalidate()
                    }
                })
        }
    }

    func registerWindowEvents(pid: pid_t, observer: AXObserver) -> Bool {
        let element = AXUIElementCreateApplication(pid)
        if AXObserverAddNotification(observer, element, kAXFocusedWindowChangedNotification as CFString, nil)
            != .success
        {
            return false
        }
        if (AXObserverAddNotification(observer, element, kAXWindowResizedNotification as CFString, nil)) != .success {
            return false
        }
        if (AXObserverAddNotification(observer, element, kAXWindowMovedNotification as CFString, nil)) != .success {
            return false
        }
        observers.updateValue(observer, forKey: pid)
        return true
    }

    func bindPair() {
        if let lastWindowId, let currentWindowId {
            setPairs(lhs: lastWindowId, rhs: currentWindowId)
        }
    }

    func breakPair() {
        if let currentWindowId {
            breakPair(currentWindowId)
        }
    }

    func breakPair(_ windowId: CGWindowID) {
        pairs
            .filter({ $0.key == windowId || $0.value == windowId })
            .forEach({ pairs.removeValue(forKey: $0.key) })
    }

    private func setPairs(lhs: CGWindowID, rhs: CGWindowID) {
        removePairForWindow(windowId: lhs)
        removePairForWindow(windowId: rhs)
        pairs.updateValue(rhs, forKey: lhs)
        pairs.updateValue(lhs, forKey: rhs)
    }

    private func removePairForWindow(windowId: CGWindowID) {
        pairs
            .filter({ $0.key == windowId || $0.value == windowId })
            .forEach({ pairs.removeValue(forKey: $0.key) })
    }

    func onWindowResized(_ element: AXUIElement) {
        let windowId = WindowUtil.getWindowId(element) ?? currentWindowId
        if let windowId,
            let match = pairs.first(where: { $0.key == windowId }),
            let resizedElement = windowIdToElement[windowId],
            let matchedElement = windowIdToElement[match.value]
        {
            LayoutManager.shared.pairWindow(resizedElement, for: matchedElement)
        }
    }

    func checkFrame(_ element: AXUIElement, windowId: CGWindowID?) {
        guard let windowId else { return }
        let frame = AXUtils.getFrameFor(element)
        if let record = layoutRecords.first(where: { $0.key == windowId }) {
            if let oldFrame = record.value.frame,
                frame != oldFrame
            {
                var newRecord = record.value
                newRecord.originalFrame = frame
                layoutRecords.updateValue(newRecord, forKey: windowId)
            }
        } else {
            layoutRecords.updateValue(LayoutRecord(originalFrame: frame), forKey: windowId)
        }
    }

    func refreshLayoutRecord(_ element: AXUIElement, windowId: CGWindowID?) {
        guard let windowId else { return }
        let frame = AXUtils.getFrameFor(element)
        guard let record = layoutRecords.first(where: { windowId == $0.key }) else { return }
        var newRecord = record.value
        newRecord.frame = frame
        layoutRecords.updateValue(newRecord, forKey: windowId)
    }

    func getOriginalFrame(_ element: AXUIElement) -> NSRect? {
        guard let windowId = WindowUtil.getWindowId(element) else { return nil }
        if let record = layoutRecords.first(where: { $0.key == windowId }) {
            return record.value.originalFrame
        }
        return nil
    }
}
