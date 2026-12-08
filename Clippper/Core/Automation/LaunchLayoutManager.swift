//
//  LaunchLayoutManager.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/26.
//
import Foundation
import SwiftUI

class LaunchLayoutManager {
    public static var shared = LaunchLayoutManager()

    @AppStorage(Constants.launchLayoutKey) var launchLayouts: [LaunchLayoutItem] = []

    private var observers: [pid_t: AXObserver] = [:]
    private var handledApps = Set<pid_t>()
    private var handledWindows = Set<CGWindowID>()
    private var windowIdToElement: [CGWindowID: AXUIElement] = [:]
    private var windowIdToPid: [CGWindowID: pid_t] = [:]

    private init() {
        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(onAppLaunch), name: NSWorkspace.didLaunchApplicationNotification,
            object: NSWorkspace.shared)
        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(onAppActivated), name: NSWorkspace.didActivateApplicationNotification,
            object: NSWorkspace.shared)
        NSWorkspace.shared.notificationCenter.addObserver(
            self, selector: #selector(onAppTerminated), name: NSWorkspace.didTerminateApplicationNotification,
            object: NSWorkspace.shared)
    }

    @objc private func onAppLaunch(notification: Notification) {
        guard
            let identifier = (notification.userInfo?["NSWorkspaceApplicationKey"] as? NSRunningApplication)?
                .bundleIdentifier
        else { return }

        checkLaunchLayout(for: identifier)
    }

    @objc private func onAppActivated(notification: Notification) {
        guard
            let application = notification.userInfo?["NSWorkspaceApplicationKey"] as? NSRunningApplication,
            let identifier = application.bundleIdentifier
        else { return }
        registerApplicationEvents(application: application)
        checkLaunchLayout(for: identifier)
    }

    @objc private func onAppTerminated(notification: Notification) {
        guard
            let application = notification.userInfo?["NSWorkspaceApplicationKey"] as? NSRunningApplication
        else { return }
        log("app terminated:", application.bundleIdentifier ?? "")
        let pid = application.processIdentifier
        if let observer = observers[pid] {
            CFRunLoopRemoveSource(CFRunLoopGetCurrent(), AXObserverGetRunLoopSource(observer), .defaultMode)
            observers.removeValue(forKey: pid)
        }
        windowIdToPid
            .filter({ $0.value == pid })
            .forEach({ (key, value) in
                windowIdToPid.removeValue(forKey: key)
                windowIdToElement.removeValue(forKey: key)
                handledWindows.remove(key)
            })
    }

    private func checkLaunchLayout(
        for identifier: String, startTime: TimeInterval = Date().timeIntervalSinceReferenceDate
    ) {
        guard launchLayouts.first(where: { $0.identifiers.contains(identifier) }) != nil else { return }
        let now = Date().timeIntervalSinceReferenceDate
        if now - startTime > 2 {
            return
        }
        guard let window = WindowUtil.getWindowList(for: identifier).first(where: { !$0.isMenubarIcon() }) else {
            checkLaunchLayout(for: identifier, startTime: startTime)
            return
        }
        if let element = AXUtils.getElementFor(identifier: identifier, windowNumber: window.id) {
            realizeLaunchLayout(element, windowId: window.id, identifier: identifier)
        }
    }

    private func realizeLaunchLayout(_ element: AXUIElement, windowId: CGWindowID? = nil, identifier: String? = nil) {
        guard let pid = AXUtils.getPid(element) else { return }
        var windowId = windowId
        if windowId == nil {
            windowId = WindowUtil.getWindowId(element)
        }
        var identifier = identifier
        if identifier == nil,
            let app = NSWorkspace.shared.runningApplications.first(where: { $0.processIdentifier == pid })
        {
            identifier = app.bundleIdentifier
        }
        guard let windowId, let identifier else { return }
        guard
            !handledWindows.contains(windowId),
            let launchLayout = launchLayouts.first(where: { $0.identifiers.contains(identifier) })
        else { return }

        if launchLayout.frequency == .firstWindow && handledApps.contains(pid) {
            return
        }

        guard let focusedWindow = AXUtils.getFocusedWindow() else { return }

        if let pidOfFocusedWindow = AXUtils.getPid(focusedWindow),
            pidOfFocusedWindow != pid
        {
            return
        }

        if let windowIdOfFocusedWindow = WindowUtil.getWindowId(focusedWindow),
            windowIdOfFocusedWindow != windowId
        {
            return
        }

        log("realize launch layout:", identifier, windowId, AXUtils.getFrameFor(element))

        self.handledApps.insert(pid)
        self.handledWindows.insert(windowId)
        QuickAction.shared.invoke(operations: launchLayout.operations, context: .init(element: element, screen: .main))
    }

    private func registerApplicationEvents(application: NSRunningApplication) {
        let pid = application.processIdentifier
        if observers.keys.contains(pid) {
            return
        }
        var observer: AXObserver?
        if AXObserverCreate(
            application.processIdentifier,
            { (observer, element, notification, userData) in
                LaunchLayoutManager.shared.realizeLaunchLayout(element)
            }, &observer) == .success
        {
            var times = 0
            Timer.scheduledTimer(
                withTimeInterval: 0.1, repeats: true,
                block: { timer in
                    times += 1
                    if self.registerWindowEvents(pid: pid, observer: observer!) {
                        self.log(
                            "Successfully create observer for application at \(times) times:",
                            application.bundleIdentifier ?? "")
                        timer.invalidate()
                        CFRunLoopAddSource(
                            CFRunLoopGetCurrent(),
                            AXObserverGetRunLoopSource(observer!),
                            .defaultMode)
                    } else if times > 50 {
                        timer.invalidate()
                        self.log("Failed to create observer for application:", application.bundleIdentifier ?? "")
                    }
                })
        }
    }

    private func registerWindowEvents(pid: pid_t, observer: AXObserver) -> Bool {
        let element = AXUIElementCreateApplication(pid)
        if AXObserverAddNotification(observer, element, kAXFocusedWindowChangedNotification as CFString, nil)
            != .success
        {
            return false
        }
        if (AXObserverAddNotification(observer, element, kAXWindowCreatedNotification as CFString, nil)) != .success {
            return false
        }
        observers.updateValue(observer, forKey: pid)
        return true
    }

    private func log(_ items: Any...) {
        #if DEBUG
            let output = items.map({ "\($0)" }).joined(separator: " ")
            print("LaunchLayoutManager: \(output)")
        #endif
    }
}
