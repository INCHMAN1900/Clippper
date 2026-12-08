//
//  Utils.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/8.
//
import Foundation
import KeyboardShortcuts
import SwiftUI

class Utils {
    public static func checkAccessibility(withPrompt: Bool = false) -> Bool {
        if !withPrompt {
            return AXIsProcessTrusted()
        }
        let options = [
            kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true
        ]
        return AXIsProcessTrustedWithOptions(options as CFDictionary)
    }

    public static func activate() {
        NSApplication.shared.activate(ignoringOtherApps: true)
    }

    public static func getFrontmostApplicationIdentifier() -> String? {
        return NSWorkspace.shared.frontmostApplication?.bundleIdentifier
    }

    public static func getFrontmostApplicationName() -> String? {
        return NSWorkspace.shared.frontmostApplication?.localizedName
    }

    public static func isRoughlyEqual(_ a: CGFloat, _ b: CGFloat, error: CGFloat = Constants.deviation) -> Bool {
        return abs(a - b) < error
    }

    public static func contains(_ a: NSRect, _ b: NSRect) -> Bool {
        let minXofA = a.origin.x
        let maxXofA = a.origin.x + a.width
        let minYofA = a.origin.y
        let maxYofA = a.origin.y + a.height
        let minXofB = b.origin.x
        let maxXofB = b.origin.x + b.width
        let minYofB = b.origin.y
        let maxYofB = b.origin.y + b.height
        return (minXofA < minXofB || Utils.isRoughlyEqual(minXofA, minXofB, error: Constants.deviation))
            && (minYofA < minYofB || Utils.isRoughlyEqual(minYofA, minYofB, error: Constants.deviation))
            && (maxXofA > maxXofB || Utils.isRoughlyEqual(maxXofA, maxXofB, error: Constants.deviation))
            && (maxYofA > maxYofB || Utils.isRoughlyEqual(maxYofA, maxYofB, error: Constants.deviation))
    }

    public static func clipSpaceFor(_ layout: NSRect, spaces: [NSRect]) -> [NSRect] {
        var clipped: [NSRect] = []
        let layoutMinX = layout.origin.x
        let layoutMaxX = layout.origin.x + layout.width
        let layoutMinY = layout.origin.y
        let layoutMaxY = layout.origin.y + layout.height

        for space in spaces {
            if Utils.contains(layout, space) {
                continue
            }

            let spacedMinX = space.origin.x
            let spacedMaxX = space.origin.x + space.width
            let spacedMinY = space.origin.y
            let spacedMaxY = space.origin.y + space.height

            if layoutMinX > spacedMaxX - Constants.deviation || layoutMaxX < spacedMinX + Constants.deviation
                || layoutMinY > spacedMaxY - Constants.deviation || layoutMaxY < spacedMinY + Constants.deviation
            {
                clipped.append(space)
                continue
            }

            let nineRealms: [NSRect] = [
                .init(x: spacedMinX, y: spacedMinY, width: layoutMinX - spacedMinX, height: layoutMinY - spacedMinY),
                .init(
                    x: max(layoutMinX, spacedMinX), y: spacedMinY, width: layoutMaxX - max(layoutMinX, spacedMinX),
                    height: layoutMinY - spacedMinY),
                .init(x: layoutMaxX, y: spacedMinY, width: spacedMaxX - layoutMaxX, height: layoutMinY - spacedMinY),

                .init(
                    x: spacedMinX, y: max(layoutMinY, spacedMinY), width: layoutMinX - spacedMinX,
                    height: layoutMaxY - max(layoutMinY, spacedMinY)),
                .init(
                    x: layoutMaxX, y: max(layoutMinY, spacedMinY), width: spacedMaxX - layoutMaxX,
                    height: layoutMaxY - max(layoutMinY, spacedMinY)),

                .init(x: spacedMinX, y: layoutMaxY, width: layoutMinX - spacedMinX, height: spacedMaxY - layoutMaxY),
                .init(
                    x: max(layoutMinX, spacedMinX), y: layoutMaxY, width: layoutMaxX - max(layoutMinX, spacedMinX),
                    height: spacedMaxY - layoutMaxY),
                .init(x: layoutMaxX, y: layoutMaxY, width: spacedMaxX - layoutMaxX, height: spacedMaxY - layoutMaxY),
            ]
            for realm in nineRealms {
                if realm.size.width < Constants.minSizeForWindow || realm.size.height < Constants.minSizeForWindow {
                    continue
                }
                clipped.append(realm)
            }
        }

        return clipped
    }

    public static func mergeSpaces(_ spaces: [NSRect]) -> [NSRect] {
        if spaces.count <= 1 {
            return spaces
        }
        var result: [NSRect] = []
        var merged = spaces[0]
        for index in 1..<spaces.count {
            let space = spaces[index]
            if Utils.isRoughlyEqual(merged.origin.x, space.origin.x, error: Constants.minSizeForWindow)
                && Utils.isRoughlyEqual(merged.width, space.width, error: Constants.minSizeForWindow)
            {
                merged = CGRect(
                    x: max(merged.origin.x, space.origin.x),
                    y: min(merged.origin.y, space.origin.y),
                    width: min(merged.width, space.width),
                    height: max(merged.origin.y + merged.height, space.origin.y + space.height)
                        - min(merged.origin.y, space.origin.y)
                )
                continue
            }
            if Utils.isRoughlyEqual(merged.origin.y, space.origin.y, error: Constants.minSizeForWindow)
                && Utils.isRoughlyEqual(merged.height, space.height, error: Constants.minSizeForWindow)
            {
                merged = CGRect(
                    x: min(merged.origin.x, space.origin.x),
                    y: max(merged.origin.y, space.origin.y),
                    width: max(merged.origin.x + merged.width, space.origin.x + space.width)
                        - min(merged.origin.x, space.origin.x),
                    height: min(merged.height, space.height)
                )
                continue
            }
            result.append(space)
        }
        result.append(merged)
        return result
    }

    public static func makeAlert(message: String, informativeText: String = "") {
        let alert = NSAlert()
        alert.messageText = message
        alert.informativeText = informativeText
        alert.runModal()
    }

    public static func getCurrentVersion() -> String? {
        return Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
    }

    public static func orderFrontWindow(window: NSWindow) {
        window.windowController?.showWindow(nil)
        Utils.activate()
        window.makeKeyAndOrderFront(nil)
    }

    public static func checkSystemEventAvailability() -> Bool {
        let testScript = [
            "tell application \"System Events\"",
            "   key code 55 using command down",
            "end",
        ].joined(separator: "\n")

        guard let script = NSAppleScript(source: testScript) else { return false }
        var error: NSDictionary?
        let _ = script.executeAndReturnError(&error)
        return error == nil
    }
}
