import KeyboardShortcuts
//
//  MenubarClips.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/11.
//
import SwiftUI

struct MenubarClipItem: Identifiable {
    var id: String
    var shortcut: KeyboardShortcuts.Name
    var operation: LayoutManager.OperationType
    var divider: Bool = false
}

struct MenubarClips: View {
    let menubarClipItems: [MenubarClipItem] = [
        .init(id: "Clip ↑", shortcut: .clipUp, operation: .Up),
        .init(id: "Clip ↓", shortcut: .clipDown, operation: .Down),
        .init(id: "Clip ←", shortcut: .clipLeft, operation: .Left),
        .init(id: "Clip →", shortcut: .clipRight, operation: .Right, divider: true),
        .init(id: "Move ↑", shortcut: .moveUp, operation: .MoveUpward),
        .init(id: "Move ↓", shortcut: .moveDown, operation: .MoveDownward),
        .init(id: "Move ←", shortcut: .moveLeft, operation: .MoveLeftward),
        .init(id: "Move →", shortcut: .moveRight, operation: .MoveRightward, divider: true),
        .init(id: "Prev Screen", shortcut: .moveToPreviousScreen, operation: .PreviousScreen),
        .init(id: "Next Screen", shortcut: .moveToNextScreen, operation: .NextScreen, divider: true),
        .init(id: "Prev Space", shortcut: .moveToPreviousSpace, operation: .PreviousSpace),
        .init(id: "Next Space", shortcut: .moveToNextSpace, operation: .NextSpace, divider: true),
        .init(id: "Maximize", shortcut: .maximize, operation: .Maximize),
        .init(id: "Center", shortcut: .center, operation: .Center),
        .init(id: "Restore", shortcut: .restore, operation: .Restore),
        .init(id: "Pair", shortcut: .pair, operation: .Pair),
    ]

    var body: some View {
        ForEach(
            menubarClipItems, id: \.id,
            content: { item in
                Button(
                    action: {
                        var operation = item.operation
                        if operation == .Center, Storage.shared.useExactCenter {
                            operation = .ExactCenter
                        }
                        LayoutManager.shared.setLayoutFor(operation: operation)
                    }, label: { Text(item.id) }
                )
                .keyboardShortcut(item.shortcut.keyboardShortcut)
                if item.divider {
                    Divider()
                }
            })
    }
}
