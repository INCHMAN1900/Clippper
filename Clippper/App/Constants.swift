//
//  Constants.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/17.
//
import Foundation
import KeyboardShortcuts
import SwiftUI

class Constants {
    static let productURL = "https://github.com/INCHMAN1900/Clippper"
    static let issuesURL = "https://github.com/INCHMAN1900/Clippper/issues"
    static let releasesURL = "https://github.com/INCHMAN1900/Clippper/releases"

    static let showMenubarIconKey = "ClipShowMenubarIcon"

    static let showClipInMenubarKey = "ClipShowClipInMenubar"
    static let showActionsInMenubarKey = "ClipShowActionsInMenubar"

    static let useExactCenterKey = "ClipUseExactCenterKey"

    static let firstLaunchKey = "ClipFirstLaunchPreference"
    static let launchAtLoginKey = "ClipLaunchAtLogin"
    static let quickFullscreenKey = "ClipQuickFullscreen"
    static let smartPairModeKey = "ClipSmartPairMode"
    static let smartPairModeSizingKey = "ClipSmartPairModeSizing"
    static let pairWindowLockKey = "ClipPairWindowLock"
    static let threeWayPairKey = "ClipThreeWayPairKey"
    static let clipHorizontalKey = "ClipClipHorizontal"
    static let clipHorizontalDefaults = [
        Clip(numerator: 1, denominator: 2),
        Clip(numerator: 1, denominator: 3),
        Clip(numerator: 1, denominator: 4),
    ]
    static let clipVerticalKey = "ClipClipVertical"
    static let clipVerticalDefaults = [
        Clip(numerator: 1, denominator: 1),
        Clip(numerator: 1, denominator: 2),
        Clip(numerator: 1, denominator: 3),
        Clip(numerator: 1, denominator: 4),
    ]
    static let clipExcludeKey = "ClipExcludes"

    static let clipScreenClipsKey = "ClipSeparateScreenConfiguration"
    static let clipScreenClipsDefaults: [ScreenClip] = []

    static let clipExcludeDefaults = [
        "com.apple.loginwindow",
        "com.apple.accessibility.universalAccessAuthWarn",
    ]
    static let clipExcludeHides = [
        "com.apple.loginwindow",
        "com.apple.accessibility.universalAccessAuthWarn",
    ]
    static let deviation: CGFloat = 2.0
    static let minSizeForWindow: CGFloat = 150.0

    static let quickActionShowScreenKey = "ClipQuickActionShowScreen"
    static let quickActionShowScreenDefault: ScreenOption = .mouseScreen

    static let quickActionsKey = "ClipQuickActions"
    static let quickActionsDefaults: [QuickAction.Action] = [
        QuickAction.Action(
            id: "Top Half",
            name: String(localized: "Top Half"),
            actions: [
                .init(id: "Top Half", type: .moveAndResizeToTopHalf)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Half",
            name: String(localized: "Bottom Half"),
            actions: [
                .init(id: "Bottom Half", type: .moveAndResizeToBottomHalf)
            ]
        ),
        QuickAction.Action(
            id: "Left Half",
            name: String(localized: "Left Half"),
            actions: [
                .init(id: "Left Half", type: .moveAndResizeToLeftHalf)
            ]
        ),
        QuickAction.Action(
            id: "Right Half",
            name: String(localized: "Right Half"),
            actions: [
                .init(id: "Right Half", type: .moveAndResizeToRightHalf)
            ]
        ),

        QuickAction.Action(
            id: "Center Half",
            name: String(localized: "Center Half"),
            actions: [
                .init(
                    id: "Center Half",
                    type: .moveAndResizeToFrame,
                    positionUnitType: .percent,
                    sizeUnitType: .percent,
                    positionPercent: .init(width: 25, height: 0),
                    sizePercent: .init(width: 50, height: 100)
                )
            ]
        ),

        QuickAction.Action(
            id: "Top Left Quarter",
            name: String(localized: "Top Left Quarter"),
            actions: [
                .init(id: "Top Left Quarter", type: .moveAndResizeToTopLeftQuarter)
            ]
        ),
        QuickAction.Action(
            id: "Top Right Quarter",
            name: String(localized: "Top Right Quarter"),
            actions: [
                .init(id: "Top Right Quarter", type: .moveAndResizeToTopRightQuarter)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Left Quarter",
            name: String(localized: "Bottom Left Quarter"),
            actions: [
                .init(id: "Bottom Left Quarter", type: .moveAndResizeToBottomLeftQuarter)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Right Quarter",
            name: String(localized: "Bottom Right Quarter"),
            actions: [
                .init(id: "Bottom Right Quarter", type: .moveAndResizeToBottomRightQuarter)
            ]
        ),

        QuickAction.Action(
            id: "Top Third",
            name: String(localized: "Top Third"),
            actions: [
                .init(id: "Top Third", type: .moveAndResizeToTopThird)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Third",
            name: String(localized: "Bottom Third"),
            actions: [
                .init(id: "Bottom Third", type: .moveAndResizeToBottomThird)
            ]
        ),
        QuickAction.Action(
            id: "Left Third",
            name: String(localized: "Left Third"),
            actions: [
                .init(id: "Left Third", type: .moveAndResizeToLeftThird)
            ]
        ),
        QuickAction.Action(
            id: "Right Third",
            name: String(localized: "Right Third"),
            actions: [
                .init(id: "Right Third", type: .moveAndResizeToRightThird)
            ]
        ),
        QuickAction.Action(
            id: "Center Third",
            name: String(localized: "Center Third"),
            actions: [
                .init(
                    id: "Center Third",
                    type: .moveAndResizeToFrame,
                    positionUnitType: .clip,
                    sizeUnitType: .clip,
                    positionClipX: Clip(numerator: 1, denominator: 3),
                    positionClipY: Clip(numerator: 0, denominator: 3),
                    sizeClipX: Clip(numerator: 1, denominator: 3),
                    sizeClipY: Clip(numerator: 1, denominator: 1)
                )
            ]
        ),

        QuickAction.Action(
            id: "Top Left Corner",
            name: String(localized: "Move to Top Left Corner"),
            actions: [
                .init(id: "Top Left Corner", type: .moveToCorner, cornerType: .topLeft)
            ]
        ),
        QuickAction.Action(
            id: "Top Right Corner",
            name: String(localized: "Move to Top Right Corner"),
            actions: [
                .init(id: "Top Right Corner", type: .moveToCorner, cornerType: .topRight)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Left Corner",
            name: String(localized: "Move to Bottom Left Corner"),
            actions: [
                .init(id: "Bottom Left Corner", type: .moveToCorner, cornerType: .bottomLeft)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Right Corner",
            name: String(localized: "Move to Bottom Right Corner"),
            actions: [
                .init(id: "Bottom Right Corner", type: .moveToCorner, cornerType: .bottomRight)
            ]
        ),

        QuickAction.Action(
            id: "Top Two Thirds",
            name: String(localized: "Top Two Thirds"),
            actions: [
                .init(id: "Top Two Thirds", type: .moveAndResizeToTopTwoThirds)
            ]
        ),
        QuickAction.Action(
            id: "Bottom Two Third",
            name: String(localized: "Bottom Two Thirds"),
            actions: [
                .init(id: "Bottom Two Thirds", type: .moveAndResizeToBottomTwoThirds)
            ]
        ),
        QuickAction.Action(
            id: "Left Two Thirds",
            name: String(localized: "Left Two Thirds"),
            actions: [
                .init(id: "Left Two Thirds", type: .moveAndResizeToLeftTwoThirds)
            ]
        ),
        QuickAction.Action(
            id: "Right Two Thirds",
            name: String(localized: "Right Two Thirds"),
            actions: [
                .init(id: "Right Two Thirds", type: .moveAndResizeToRightTwoThirds)
            ]
        ),
        QuickAction.Action(
            id: "Center Two Thirds",
            name: String(localized: "Center Two Thirds"),
            actions: [
                .init(
                    id: "Center Two Thirds",
                    type: .moveAndResizeToFrame,
                    positionUnitType: .clip,
                    sizeUnitType: .clip,
                    positionClipX: Clip(numerator: 1, denominator: 6),
                    positionClipY: Clip(numerator: 0, denominator: 6),
                    sizeClipX: Clip(numerator: 2, denominator: 3),
                    sizeClipY: Clip(numerator: 1, denominator: 1)
                )
            ]
        ),
    ]

    static let launchLayoutKey = "ClipLaunchWithLayoutKey"
}
