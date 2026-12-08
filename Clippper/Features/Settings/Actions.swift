import Combine
import KeyboardShortcuts
//
//  RingOperation.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/25.
//
import SwiftUI

struct ActionView: View {
    @Binding var action: QuickAction.Action

    @StateObject private var storage = Storage.shared
    @State private var editing = false
    @State private var observer: Any? = nil

    var body: some View {
        VStack {
            HStack(alignment: .top) {
                HStack(alignment: .bottom) {
                    Text($action.name.wrappedValue)
                        .lineLimit(1)
                    Text(action.operations.count == 1 ? "1 operation" : "\(action.operations.count) operations")
                        .font(.system(size: 12))
                        .opacity(0.5)
                }
                Spacer()
                Button(
                    action: {
                        editing.toggle()
                    },
                    label: {
                        Text("Edit")
                    })
                Button(
                    action: {
                        QuickAction.shared.invoke(action: action)
                    },
                    label: {
                        Text("Debug")
                    })
            }
            HStack {
                Text("Shortcut")
                KeyboardShortcuts.Recorder(for: ShortcutsSlotManager.shared.shortcutName(for: action)) { _ in
                    ShortcutsSlotManager.shared.syncShortcut(for: action)
                }

                Spacer()
            }.frame(maxWidth: .infinity, minHeight: 22)
        }
        .padding(.top, 8)
        .padding(.bottom, 6)
        .sheet(
            isPresented: $editing,
            content: {
                QuickActionEditor(action: $action)
            }
        )
        .onAppear {
            observer = NotificationCenter.default.addObserver(
                forName: .editAction, object: nil, queue: OperationQueue.main,
                using: { notification in
                    if let actionId = notification.userInfo?["actionId"] as? String,
                        actionId == action.id
                    {
                        self.editing = true
                    }
                })
        }
        .onDisappear {
            if let observer {
                NotificationCenter.default.removeObserver(observer)
            }
        }
    }
}

struct Actions: View {
    var quickAction = QuickAction.shared

    @StateObject var storage = Storage.shared
    @AppStorage(Constants.quickActionsKey) var actions = Constants.quickActionsDefaults

    @State var selected = Set<QuickAction.Action.ID>()

    var body: some View {
        ZStack {
            Form {
                Section {
                    HStack {
                        Text("Menu Shortcut")
                        Spacer()
                        KeyboardShortcuts.Recorder(for: .launchQuickAction)
                    }
                    Picker(
                        selection: $storage.quickActionShowScreenOn,
                        content: {
                            ForEach(
                                ScreenOption.allCases, id: \.rawValue,
                                content: { option in
                                    Text(option.getLabel())
                                        .tag(option)
                                })
                        },
                        label: {
                            Text("Show Menu On")
                        })
                    Toggle(
                        isOn: $storage.showActionsInMenubar,
                        label: {
                            Text("Show Actions in Menubar")
                        })
                } header: {
                    Text("Configuration")
                        .padding(.leading, -8)
                }
                Section {
                    VStack {
                        if actions.count == 0 {
                            PlaceholderView(text: "Click + to add actions")
                        } else {
                            List(selection: $selected) {
                                ForEach($actions, id: \.id) { action in
                                    ActionView(action: action)
                                        .tag(action.id.wrappedValue)
                                }
                                .onMove { indices, newOffset in
                                    actions.move(fromOffsets: indices, toOffset: newOffset)
                                }
                                .onDelete { offsets in
                                    let ids = offsets.map({ actions[$0] }).map({ $0.id })
                                    remove(ids: Set(ids))
                                }
                            }
                            .listStyle(.bordered(alternatesRowBackgrounds: true))
                            .onDeleteCommand(perform: {
                                removeSelected()
                            })
                        }
                        HStack {
                            AddRemoveBar(
                                addDisabled: false,
                                removeDisabled: selected.count == 0,
                                onAdd: {
                                    let newAction = QuickAction.Action()
                                    actions.append(newAction)

                                    DispatchQueue.main.asyncAfter(
                                        deadline: .now() + 0.1,
                                        execute: {
                                            NotificationCenter.default.post(
                                                name: .editAction, object: nil, userInfo: ["actionId": newAction.id])
                                        })
                                },
                                onRemove: {
                                    removeSelected()
                                }
                            )
                            Spacer()
                        }
                        .padding(.horizontal, 5)
                        .padding(.top, -5)
                        .padding(.bottom, 5)
                    }
                    .ignoresSafeArea()
                    .padding(-10)
                } header: {
                    Text("Actions")
                        .padding(.leading, -8)
                }
            }
            .formStyle(.grouped)
        }
        .frame(minWidth: 500, minHeight: 600)
    }

    func removeSelected() {
        remove(ids: selected)
        selected = []
    }

    func remove(ids: Set<QuickAction.Action.ID>) {
        ids.forEach({ id in
            if let action = actions.first(where: { $0.id == id }) {
                ShortcutsSlotManager.shared.clearShortcut(for: action)
            }
        })
        actions.removeAll(where: { ids.contains($0.id) })
    }
}

#Preview {
    Actions()
}
