//
//  SpaceManager.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/11.
//
import Foundation
import SwiftUI

class SpaceManager {
    enum SpaceDirection {
        case prev
        case next
    }

    public static let shared = SpaceManager()

    private var currentElement: AXUIElement? = nil
    private var currentEvent: SpaceDirection? = nil
    private var monitors: [Any?] = []

    private init() {
        let localMonitor = NSEvent.addLocalMonitorForEvents(matching: .flagsChanged, handler: { self.checkEvent($0) })
        let globalMonitor = NSEvent.addGlobalMonitorForEvents(
            matching: .flagsChanged, handler: { let _ = self.checkEvent($0) })
        monitors.append(localMonitor)
        monitors.append(globalMonitor)
    }

    deinit {
        for monitor in monitors {
            if let monitor {
                NSEvent.removeMonitor(monitor)
            }
        }
        monitors.removeAll()
    }

    private func checkEvent(_ event: NSEvent) -> NSEvent? {
        if event.modifiers.isEmpty {
            if let currentElement, let currentEvent {
                log("Execute last event from event monitor")
                execute(currentElement, direction: currentEvent)
                return nil
            }
        }
        return event
    }

    public func moveToSpace(_ element: AXUIElement, direction: SpaceDirection) {
        currentElement = element
        currentEvent = direction

        if let event = NSApp.currentEvent {
            if event.modifiers.isEmpty {
                log("Execute immediately since current event has no modifier")
                execute(element, direction: direction)
            } else {
                log("Delay execution cause current event has modifiers")
            }
        } else {
            log("Execute immediately since there is no event found")
            execute(element, direction: direction)
        }
    }

    private func execute(_ element: AXUIElement, direction: SpaceDirection) {
        currentElement = nil
        currentEvent = nil

        guard
            let screen = NSScreen.screens.first,
            Utils.checkSystemEventAvailability()
        else { return }

        log("Move to space start")
        let displayId = CGMainDisplayID()
        let frame = AXUtils.getFrameFor(element)
        var oldMousePosition = NSEvent.mouseLocation
        oldMousePosition.y = screen.frame.height - oldMousePosition.y
        oldMousePosition = oldMousePosition.takeIntValue()
        let mousePosition = frame.origin.takeIntValue() + .init(x: 80, y: 5)

        let event = CGEvent(
            mouseEventSource: nil, mouseType: .leftMouseDown, mouseCursorPosition: mousePosition, mouseButton: .left)
        event?.post(tap: .cghidEventTap)

        self.switchSpace(direction: direction)

        DispatchQueue.main.asyncAfter(
            deadline: .now() + 0.3,
            execute: {
                let event2 = CGEvent(
                    mouseEventSource: nil, mouseType: .leftMouseUp, mouseCursorPosition: mousePosition,
                    mouseButton: .left)
                event2?.post(tap: .cghidEventTap)
                CGDisplayMoveCursorToPoint(displayId, oldMousePosition)
            })
    }

    private func switchSpace(direction: SpaceDirection) {
        var keyCode = 0
        switch direction {
        case .prev:
            keyCode = 123
        case .next:
            keyCode = 124
        }

        let spaceScript = [
            "tell application \"System Events\"",
            "   key code \(keyCode) using control down",
            "end",
        ].joined(separator: "\n")

        var error: NSDictionary?
        if let scriptObject = NSAppleScript(source: spaceScript) {
            let _ = scriptObject.executeAndReturnError(&error)
            if let error {
                log("Error while invoking AppleScript,", error)
            }
        }
    }

    private func log(_ items: Any...) {
        #if DEBUG
            let output = items.map({ "\($0)" }).joined(separator: " ")
            print("SpaceManager: \(output)")
        #endif
    }
}
