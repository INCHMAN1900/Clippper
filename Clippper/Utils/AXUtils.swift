//
//  AXUtils.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/10.
//
import Foundation
import SwiftUI

class AXUtils {
    public static func getFocusedWindow() -> AXUIElement? {
        var focusedApp: AnyObject?
        AXUIElementCopyAttributeValue(
            AXUIElementCreateSystemWide(), kAXFocusedApplicationAttribute as CFString, &focusedApp)

        if focusedApp == nil {
            return nil
        }

        var focusedWindow: AnyObject?
        let _ = AXUIElementCopyAttributeValue(
            focusedApp as! AXUIElement, kAXFocusedWindowAttribute as CFString, &focusedWindow)

        if focusedWindow == nil {
            return nil
        }
        return focusedWindow as! AXUIElement?
    }

    public static func getElementFor(identifier: String, windowNumber: CGWindowID) -> AXUIElement? {
        var focusedApp: AnyObject?
        AXUIElementCopyAttributeValue(
            AXUIElementCreateSystemWide(), kAXFocusedApplicationAttribute as CFString, &focusedApp)

        if focusedApp == nil {
            return nil
        }

        var windows: CFArray?
        AXUIElementCopyAttributeValues(focusedApp as! AXUIElement, kAXWindowsAttribute as CFString, 0, 9999, &windows)
        return (windows as? [AXUIElement])?.first(where: { WindowUtil.getWindowId($0) == windowNumber })
    }

    public static func getAXMainDisplayFrame() -> CGRect {
        var main = NSScreen.screens[0]
        for screen in NSScreen.screens {
            if screen.frame.origin == .zero {
                main = screen
                break
            }
        }
        return CGRect(
            x: main.frame.origin.x, y: main.frame.origin.y + main.frame.height, width: main.frame.size.width,
            height: main.frame.size.height)
    }

    public static func getAXScreenFrame(_ screen: NSScreen) -> CGRect {
        let mainDisplay = getAXMainDisplayFrame()
        let frame = screen.frame
        let size = frame.size
        let origin = CGPoint(x: frame.origin.x, y: mainDisplay.origin.y - (frame.origin.y + frame.height))
        return CGRect(origin: origin, size: size)
    }

    public static func getAXScreenVisibleFrame(_ screen: NSScreen) -> CGRect {
        let mainDisplay = getAXMainDisplayFrame()
        let visibleFrame = screen.visibleFrame
        let size = visibleFrame.size
        let origin = CGPoint(
            x: visibleFrame.origin.x, y: mainDisplay.origin.y - (visibleFrame.origin.y + visibleFrame.height))
        return CGRect(origin: origin, size: size)
    }

    public static func getAXScreenFrameRelative(_ screen: NSScreen) -> CGRect {
        let frame = screen.frame
        let visibleFrame = screen.visibleFrame
        let size = visibleFrame.size
        let origin = CGPoint(
            x: visibleFrame.origin.x - frame.origin.x,
            y: frame.height - (visibleFrame.origin.y - frame.origin.y) - visibleFrame.height)
        return CGRect(origin: origin, size: size)
    }

    public static func isResizable(_ element: AXUIElement) -> Bool {
        var resizable: DarwinBoolean = false
        let status = AXUIElementIsAttributeSettable(element, kAXSizeAttribute as CFString, &resizable)
        if status == .success {
            return resizable.boolValue
        }
        return true
    }

    public static func getSizeFor(_ element: AXUIElement, initial: CGSize = .zero) -> CGSize {
        var size = initial
        var attribute: AnyObject?
        if AXUIElementCopyAttributeValue(element, kAXSizeAttribute as CFString, &attribute) != .success {
            return size
        }
        let _ = !AXValueGetValue(attribute as! AXValue, AXValueType.cgSize, &size)
        return size
    }

    public static func getPositionFor(_ element: AXUIElement, initial: CGPoint = .zero) -> CGPoint {
        var position = initial
        var attribute: AnyObject?
        if AXUIElementCopyAttributeValue(element, kAXPositionAttribute as CFString, &attribute) != .success {
            return position
        }
        let _ = !AXValueGetValue(attribute as! AXValue, AXValueType.cgPoint, &position)
        return position
    }

    public static func getFrameFor(_ element: AXUIElement) -> NSRect {
        return NSRect(origin: getPositionFor(element), size: getSizeFor(element))
    }

    public static func setSizeFor(_ element: AXUIElement, size: CGSize) {
        var _size = size
        _size.width = floor(size.width)
        _size.height = floor(size.height)
        let axSize = AXValueCreate(AXValueType(rawValue: kAXValueCGSizeType)!, &_size)!
        AXUIElementSetAttributeValue(element, kAXSizeAttribute as CFString, axSize)
    }

    public static func setPositionFor(_ element: AXUIElement, position: CGPoint) {
        var _position = position
        _position.x = floor(position.x)
        _position.y = floor(position.y)
        let axPosition = AXValueCreate(AXValueType(rawValue: kAXValueCGPointType)!, &_position)!
        AXUIElementSetAttributeValue(element, kAXPositionAttribute as CFString, axPosition)
    }

    public static func setFrameFor(_ element: AXUIElement, frame: NSRect, sizeFirst: Bool = false) {
        if sizeFirst {
            setSizeFor(element, size: frame.size)
            setPositionFor(element, position: frame.origin)
        } else {
            setPositionFor(element, position: frame.origin)
            setSizeFor(element, size: frame.size)
        }
    }

    public static func getPid(_ element: AXUIElement) -> pid_t? {
        var pid = pid_t(0)
        let result = AXUIElementGetPid(element, &pid)
        guard result == .success else { return nil }
        return pid
    }
}
