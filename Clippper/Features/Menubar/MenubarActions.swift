import KeyboardShortcuts
//
//  MenubarClips.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/11.
//
import SwiftUI

struct MenubarActions: View {
    @AppStorage(Constants.quickActionsKey) var actions = Constants.quickActionsDefaults

    var body: some View {
        ForEach(
            actions,
            content: { action in
                let shortcut = ShortcutsSlotManager.shared.shortcutName(for: action).keyboardShortcut
                if let shortcut {
                    Button(
                        action: {
                            QuickAction.shared.invoke(action: action)
                        },
                        label: {
                            Text(action.name)
                        }
                    )
                    .keyboardShortcut(shortcut)
                } else {
                    Button(
                        action: {
                            QuickAction.shared.invoke(action: action)
                        },
                        label: {
                            Text(action.name)
                        })
                }
            })
    }
}
