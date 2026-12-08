import AppKit
//
//  ShortcutsManager.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/8.
//
import CoreFoundation
import Foundation
import KeyboardShortcuts
import SwiftUI

extension KeyboardShortcuts.Name {
    static let maximize = Self("maxmize", initial: .init(.f, modifiers: [.control, .option]))
    static let minimize = Self("minimize")
    static let center = Self("center", initial: .init(.c, modifiers: [.control, .option]))
    static let pair = Self("pair", initial: .init(.p, modifiers: [.control, .option]))
    static let pairFor3 = Self("pair43")
    static let restore = Self("restore")

    static let clipLeft = Self("clipLeft", initial: .init(.leftArrow, modifiers: [.control, .option]))
    static let clipRight = Self("clipRight", initial: .init(.rightArrow, modifiers: [.control, .option]))
    static let clipUp = Self("clipUp", initial: .init(.upArrow, modifiers: [.control, .option]))
    static let clipDown = Self("clipDown", initial: .init(.downArrow, modifiers: [.control, .option]))

    static let clipLeftHalf = Self("clipLeftHalf")
    static let clipRightHalf = Self("clipRightHalf")
    static let clipUpHalf = Self("clipTopHalf")
    static let clipDownHalf = Self("clipBottomHalf")

    static let clipUpLeft = Self("clipTopLeft")
    static let clipUpRight = Self("clipTopRight")
    static let clipDownLeft = Self("clipBottomLeft")
    static let clipDownRight = Self("clipBottomRight")

    static let moveLeft = Self("moveLeft", initial: .init(.leftArrow, modifiers: [.command, .control, .option]))
    static let moveRight = Self("moveRight", initial: .init(.rightArrow, modifiers: [.command, .control, .option]))
    static let moveUp = Self("moveUp", initial: .init(.upArrow, modifiers: [.command, .control, .option]))
    static let moveDown = Self("moveDown", initial: .init(.downArrow, modifiers: [.command, .control, .option]))

    static let moveTopLeft = Self("moveTopLeft")
    static let moveTopRight = Self("moveTopRight")
    static let moveBottomLeft = Self("moveBottomLeft")
    static let moveBottomRight = Self("moveBottomRight")

    static let moveUpwardLittle = Self("moveUpwardLittle")
    static let moveDownwardLittle = Self("moveDownwardLittle")
    static let moveLeftwardLittle = Self("moveLeftwardLittle")
    static let moveRightwardLittle = Self("moveRightwardLittle")

    static let moveToNextScreen = Self(
        "moveToNextScreen", initial: .init(.rightBracket, modifiers: [.control, .option]))
    static let moveToPreviousScreen = Self(
        "moveToPreviousScreen", initial: .init(.leftBracket, modifiers: [.control, .option]))
    static let moveToNextSpace = Self("moveToNextSpace", initial: .init(.period, modifiers: [.control, .option]))
    static let moveToPreviousSpace = Self(
        "moveToPreviousSpace", initial: .init(.comma, modifiers: [.control, .option]))

    static let launchQuickAction = Self("launchQuickAction")

    static let slot0 = Self("Slot0")
    static let slot1 = Self("Slot1")
    static let slot2 = Self("Slot2")
    static let slot3 = Self("Slot3")
    static let slot4 = Self("Slot4")
    static let slot5 = Self("Slot5")
    static let slot6 = Self("Slot6")
    static let slot7 = Self("Slot7")
    static let slot8 = Self("Slot8")
    static let slot9 = Self("Slot9")
    static let slot10 = Self("Slot10")
    static let slot11 = Self("Slot11")
    static let slot12 = Self("Slot12")
    static let slot13 = Self("Slot13")
    static let slot14 = Self("Slot14")
    static let slot15 = Self("Slot15")
    static let slot16 = Self("Slot16")
    static let slot17 = Self("Slot17")
    static let slot18 = Self("Slot18")
    static let slot19 = Self("Slot19")
    static let slot20 = Self("Slot20")
    static let slot21 = Self("Slot21")
    static let slot22 = Self("Slot22")
    static let slot23 = Self("Slot23")
    static let slot24 = Self("Slot24")
    static let slot25 = Self("Slot25")
    static let slot26 = Self("Slot26")
    static let slot27 = Self("Slot27")
    static let slot28 = Self("Slot28")
    static let slot29 = Self("Slot29")
    static let slot30 = Self("Slot30")
    static let slot31 = Self("Slot31")
    static let slot32 = Self("Slot32")
    static let slot33 = Self("Slot33")
    static let slot34 = Self("Slot34")
    static let slot35 = Self("Slot35")
    static let slot36 = Self("Slot36")
    static let slot37 = Self("Slot37")
    static let slot38 = Self("Slot38")
    static let slot39 = Self("Slot39")
    static let slot40 = Self("Slot40")
    static let slot41 = Self("Slot41")
}

@MainActor
final class ShortcutsManagerState: ObservableObject {
    private var monitors: [Any?] = []
    private var isFnPressed = false
    private var lastFnPressTime: Int64 = 0

    private let configs: [(key: KeyboardShortcuts.Name, operation: LayoutManager.OperationType)] = [
        (key: .clipLeft, operation: .Left),
        (key: .clipRight, operation: .Right),
        (key: .clipUp, operation: .Up),
        (key: .clipDown, operation: .Down),

        (key: .clipLeftHalf, operation: .LeftHalf),
        (key: .clipRightHalf, operation: .RightHalf),
        (key: .clipUpHalf, operation: .TopHalf),
        (key: .clipDownHalf, operation: .BottomHalf),

        (key: .clipUpLeft, operation: .TopLeftQuarter),
        (key: .clipUpRight, operation: .TopRightQuarter),
        (key: .clipDownLeft, operation: .BottomLeftQuarter),
        (key: .clipDownRight, operation: .BottomRightQuarter),

        (key: .moveLeft, operation: .MoveLeftward),
        (key: .moveRight, operation: .MoveRightward),
        (key: .moveUp, operation: .MoveUpward),
        (key: .moveDown, operation: .MoveDownward),

        (key: .moveTopLeft, operation: .MoveTopLeftCorner),
        (key: .moveTopRight, operation: .MoveTopRightCorner),
        (key: .moveBottomLeft, operation: .MoveBottomLeftCorner),
        (key: .moveBottomRight, operation: .MoveBottomRightCorner),

        (key: .moveUpwardLittle, operation: .MoveUpwardLittle),
        (key: .moveDownwardLittle, operation: .MoveDownwardLittle),
        (key: .moveLeftwardLittle, operation: .MoveLeftwardLittle),
        (key: .moveRightwardLittle, operation: .MoveRightwardLittle),

        (key: .maximize, operation: .Maximize),
        (key: .center, operation: .Center),
        (key: .pair, operation: .Pair),
        (key: .pairFor3, operation: .PairFor3),
        (key: .restore, operation: .Restore),

        (key: .moveToNextScreen, operation: .NextScreen),
        (key: .moveToPreviousScreen, operation: .PreviousScreen),
        (key: .moveToNextSpace, operation: .NextSpace),
        (key: .moveToPreviousSpace, operation: .PreviousSpace),
    ]

    init() {
        for (key, operation) in configs {
            KeyboardShortcuts.onKeyDown(
                for: key,
                action: {
                    var operation = operation
                    if key == .center, Storage.shared.useExactCenter {
                        operation = .ExactCenter
                    }
                    LayoutManager.shared.setLayoutFor(operation: operation)
                })
        }

        KeyboardShortcuts.onKeyDown(
            for: .launchQuickAction,
            action: {
                QuickActionWindowController.shared.showup()
            })

        monitors.append(
            NSEvent.addGlobalMonitorForEvents(matching: .flagsChanged, handler: onGlobalFlagChanged)
        )
        monitors.append(
            NSEvent.addLocalMonitorForEvents(matching: .flagsChanged, handler: onLocalFlagChanged)
        )
    }

    func onLocalFlagChanged(event: NSEvent) -> NSEvent {
        onGlobalFlagChanged(event: event)
        return event
    }

    func onGlobalFlagChanged(event: NSEvent) {
        if !UserDefaults.standard.bool(forKey: Constants.quickFullscreenKey) {
            return
        }

        let now = Date.timestamp()
        let keyCode = event.keyCode
        let modifierFlags = event.modifierFlags

        if keyCode == 63 && modifierFlags.intersection(.deviceIndependentFlagsMask).contains(.function) {
            if now - lastFnPressTime < 250 {
                LayoutManager.shared.setLayoutFor(operation: .Maximize)
            }
            isFnPressed = true
            lastFnPressTime = now
        }

        if keyCode == 63 && modifierFlags.intersection(.deviceIndependentFlagsMask) == [] {
            isFnPressed = false
        }
    }
}

@MainActor
class ShortcutsSlotManager {
    public static let shared = ShortcutsSlotManager()
    private init() {}

    @AppStorage(Constants.quickActionsKey) var actions = Constants.quickActionsDefaults

    let slots: [KeyboardShortcuts.Name] = [
        .slot0,
        .slot1,
        .slot2,
        .slot3,
        .slot4,
        .slot5,
        .slot6,
        .slot7,
        .slot8,
        .slot9,
        .slot10,
        .slot11,
        .slot12,
        .slot13,
        .slot14,
        .slot15,
        .slot16,
        .slot17,
        .slot18,
        .slot19,
        .slot20,
        .slot21,
        .slot22,
        .slot23,
        .slot24,
        .slot25,
        .slot26,
        .slot27,
        .slot28,
        .slot29,
        .slot30,
        .slot31,
        .slot32,
        .slot33,
        .slot34,
        .slot35,
        .slot36,
        .slot37,
        .slot38,
        .slot39,
        .slot40,
        .slot41,
    ]

    public func shortcutName(for action: QuickAction.Action) -> KeyboardShortcuts.Name {
        if let slot = action.shortcutSlot, let slotName = getSlot(slot: slot) {
            return slotName
        }
        return KeyboardShortcuts.Name("action_\(action.id)")
    }

    public func hasShortcut(for action: QuickAction.Action) -> Bool {
        KeyboardShortcuts.getShortcut(for: shortcutName(for: action)) != nil
    }

    public func initWorkflowShortcuts() {
        for action in actions {
            syncShortcut(for: action)
        }
    }

    public func syncShortcut(for action: QuickAction.Action) {
        let name = shortcutName(for: action)
        if KeyboardShortcuts.getShortcut(for: name) != nil {
            KeyboardShortcuts.onKeyDown(
                for: name,
                action: { [weak self] in
                    guard let self, let current = self.actions.first(where: { action.id == $0.id }) else {
                        return
                    }
                    QuickAction.shared.invoke(action: current)
                })
            KeyboardShortcuts.enable(name)
        } else {
            KeyboardShortcuts.disable(name)
        }
    }

    public func clearShortcut(for action: QuickAction.Action) {
        let name = shortcutName(for: action)
        KeyboardShortcuts.reset([name])
        KeyboardShortcuts.disable(name)
    }

    public func getSlot(slot: Int) -> KeyboardShortcuts.Name? {
        if slot >= 0 && slot < slots.count {
            return slots[slot]
        }
        return nil
    }

}
