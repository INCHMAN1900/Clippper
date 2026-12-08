//
//  WindowUtils.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/22.
//
import Foundation
import SwiftUI

class WindowUtil {
    static func getWindowId(_ element: AXUIElement) -> CGWindowID? {
        var cgWindowId = CGWindowID()
        if _AXUIElementGetWindow(element, &cgWindowId) == .success {
            return cgWindowId
        }
        return nil
    }

    static func getWindowIdLegacy(_ element: AXUIElement) -> CGWindowID? {
        guard let pid = AXUtils.getPid(element) else {
            return nil
        }

        let frame = CGRect(origin: AXUtils.getPositionFor(element), size: AXUtils.getSizeFor(element))

        if let info = (getWindowList().first { $0.pid == pid && $0.frame == frame }) {
            return info.id
        }
        return nil
    }

    static func getWindowInfo(_ element: AXUIElement) -> WindowInfo? {
        guard let windowId = getWindowId(element) else { return nil }
        return getWindowList().first { $0.id == windowId }
    }

    static func getPid(_ element: AXUIElement) -> pid_t? {
        var pid = pid_t(0)
        let result = AXUIElementGetPid(element, &pid)
        guard result == .success else { return nil }
        return pid
    }

    static func getWindowList(ids: [CGWindowID]? = nil, all: Bool = false) -> [WindowInfo] {
        var infos = [WindowInfo]()
        var rawInfos: CFArray?
        if let ids {
            let values = UnsafeMutablePointer<UnsafeRawPointer?>.allocate(capacity: ids.count)
            for (i, id) in ids.enumerated() {
                values[i] = UnsafeRawPointer(bitPattern: UInt(id))
            }
            let rawIds = CFArrayCreate(kCFAllocatorDefault, values, ids.count, nil)
            rawInfos = CGWindowListCreateDescriptionFromArray(rawIds)
        } else {
            rawInfos = CGWindowListCopyWindowInfo(
                [all ? .optionAll : .optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID)
        }
        if let rawInfos {
            let count = rawInfos.getCount()
            for i in 0..<count {
                let rawInfo = rawInfos.getValue(i) as CFDictionary
                let rawId = rawInfo.getValue(kCGWindowNumber) as CFNumber
                let rawLevel = rawInfo.getValue(kCGWindowLayer) as CFNumber
                let rawFrame = rawInfo.getValue(kCGWindowBounds) as CFDictionary
                let rawPid = rawInfo.getValue(kCGWindowOwnerPID) as CFNumber
                let rawProcessName = rawInfo.getValue(kCGWindowOwnerName) as CFString?
                let rawName = rawInfo.getValue(kCGWindowName) as CFString
                let id = CGWindowID(truncating: rawId)
                let level = CGWindowLevel(truncating: rawLevel)
                guard let frame = CGRect(dictionaryRepresentation: rawFrame) else {
                    continue
                }
                let pid = pid_t(truncating: rawPid)
                var processName: String?
                if let rawProcessName {
                    processName = String(rawProcessName)
                }
                let info = WindowInfo(
                    id: id, name: rawName as String, level: level, frame: frame, pid: pid, processName: processName)
                infos.append(info)
            }
        }
        return infos
    }

    static func getWindowList(for identifier: String) -> [WindowInfo] {
        guard
            let pid = NSWorkspace.shared.runningApplications.first(where: { $0.bundleIdentifier == identifier })?
                .processIdentifier
        else { return [] }
        return getWindowList().filter({ $0.pid == pid })
    }
}

struct WindowInfo {
    let id: CGWindowID
    let name: String
    let level: CGWindowLevel
    let frame: CGRect
    let pid: pid_t
    let processName: String?

    func isMenubarIcon() -> Bool {
        frame.origin.y == 0 && frame.height < 40
    }
}

extension CFArray {
    func getValue<T>(_ index: CFIndex) -> T {
        return unsafeBitCast(CFArrayGetValueAtIndex(self, index), to: T.self)
    }

    func getCount() -> CFIndex {
        return CFArrayGetCount(self)
    }
}

extension CFDictionary {
    func getValue<T>(_ key: CFString) -> T {
        return unsafeBitCast(CFDictionaryGetValue(self, unsafeBitCast(key, to: UnsafeRawPointer.self)), to: T.self)
    }
}
