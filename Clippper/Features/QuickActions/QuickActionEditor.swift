import KeyboardShortcuts
//
//  ActionEditor.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/26.
//
import SwiftUI

struct MoveAndResizeOperationEditor: View {
    @Binding var operation: QuickAction.Operation

    @State var editing: Bool = false

    var body: some View {
        let options: [(label: LocalizedStringKey, types: [[QuickAction.OperationType]])] = [
            (
                label: "Maximize",
                types: [
                    [.moveAndResizeToMaximize]
                ]
            ),
            (
                label: "Halves",
                types: [
                    [
                        .moveAndResizeToTopHalf,
                        .moveAndResizeToBottomHalf,
                        .moveAndResizeToLeftHalf,
                        .moveAndResizeToRightHalf,
                    ]
                ]
            ),
            (
                label: "Quarters",
                types: [
                    [
                        .moveAndResizeToTopLeftQuarter,
                        .moveAndResizeToTopRightQuarter,
                        .moveAndResizeToBottomLeftQuarter,
                        .moveAndResizeToBottomRightQuarter,
                    ]
                ]
            ),
            (
                label: "Thirds",
                types: [
                    [
                        .moveAndResizeToTopThird,
                        .moveAndResizeToBottomThird,
                        .moveAndResizeToLeftThird,
                        .moveAndResizeToRightThird,
                    ],
                    [
                        .moveAndResizeToTopTwoThirds,
                        .moveAndResizeToBottomTwoThirds,
                        .moveAndResizeToLeftTwoThirds,
                        .moveAndResizeToRightTwoThirds,
                    ],
                    [
                        .moveAndResizeToHorizontalCenterThird,
                        .moveAndResizeToVerticalCenterThird,
                    ],
                ]
            ),
            (
                label: "Fourths",
                types: [
                    [
                        .moveAndResizeToTopFourth,
                        .moveAndResizeToBottomFourth,
                        .moveAndResizeToLeftFourth,
                        .moveAndResizeToRightFourth,
                    ],
                    [
                        .moveAndResizeToTopThreeFourths,
                        .moveAndResizeToBottomThreeFourths,
                        .moveAndResizeToLeftThreeFourths,
                        .moveAndResizeToRightThreeFourths,
                    ],
                ]
            ),
            (
                label: "Fifths",
                types: [
                    [
                        .moveAndResizeToTopFifth,
                        .moveAndResizeToBottomFifth,
                        .moveAndResizeToLeftFifth,
                        .moveAndResizeToRightFifth,
                    ],
                    [
                        .moveAndResizeToTopTwoFifths,
                        .moveAndResizeToBottomTwoFifths,
                        .moveAndResizeToLeftTwoFifths,
                        .moveAndResizeToRightTwoFifths,
                    ],
                    [
                        .moveAndResizeToTopThreeFifths,
                        .moveAndResizeToBottomThreeFifths,
                        .moveAndResizeToLeftThreeFifths,
                        .moveAndResizeToRightThreeFifths,
                    ],
                    [
                        .moveAndResizeToTopFourFifths,
                        .moveAndResizeToBottomFourFifths,
                        .moveAndResizeToLeftFourFifths,
                        .moveAndResizeToRightFourFifths,
                    ],
                ]
            ),

            (
                label: "Sixths",
                types: [
                    [
                        .moveAndResizeToTopSixth,
                        .moveAndResizeToBottomSixth,
                        .moveAndResizeToLeftSixth,
                        .moveAndResizeToRightSixth,
                    ],
                    [
                        .moveAndResizeToTopFiveSixths,
                        .moveAndResizeToBottomFiveSixths,
                        .moveAndResizeToLeftFiveSixths,
                        .moveAndResizeToRightFiveSixths,
                    ],
                ]
            ),
            (
                label: "Custom Layout",
                types: [
                    [.moveAndResizeToFrame]
                ]
            ),
        ]

        HStack {
            Text("Move&Resize to")
            QuickActionMenu(options: options, value: $operation.type, getLabel: { $0.getLabel() })
            Spacer()
            if operation.type == .moveAndResizeToMaximize {
                Text("space left on edges")
                ActionNumberField(value: $operation.aroundSpace)
                Text("pt")
            }
            if operation.type == .moveAndResizeToFrame {
                Button(
                    action: {
                        editing.toggle()
                    },
                    label: {
                        Text("Edit")
                    })
            }
        }
        .sheet(
            isPresented: $editing,
            content: {
                VStack(spacing: 4) {
                    HStack {
                        Text("Position")
                        Spacer()
                        UnitValuePicker(
                            unitType: $operation.positionUnitType, ptValue: $operation.position,
                            percentValue: $operation.positionPercent, clipValueX: $operation.positionClipX,
                            clipValueY: $operation.positionClipY, canBeZero: true)
                    }
                    .frame(minHeight: 28)
                    HStack {
                        Text("Size")
                        Spacer()
                        UnitValuePicker(
                            unitType: $operation.sizeUnitType, ptValue: $operation.size,
                            percentValue: $operation.sizePercent, clipValueX: $operation.sizeClipX,
                            clipValueY: $operation.sizeClipY)
                    }
                    .frame(minHeight: 28)
                }
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
            })
    }
}

struct MoveOperationEditor: View {
    @Binding var operation: QuickAction.Operation

    var body: some View {
        HStack {
            if operation.type == .moveByDistance {
                Text("Move by")
            } else {
                Text("Move to")
            }

            let actionTypes = QuickAction.OperationType.allCases.filter({ $0.isMove() })

            if operation.type == .moveToCenter {
                QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
                Spacer()
                Toggle(
                    isOn: $operation.exactCenter,
                    label: {
                        Text("Exact Center")
                    })
            }
            if operation.type == .moveToCorner {
                QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
                Spacer()
                QuickActionMenu(
                    options: QuickAction.CornerTypes.allCases, value: $operation.cornerType, getLabel: { $0.getLabel() }
                )
            }
            if operation.type == .moveToEdge {
                QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
                Spacer()
                QuickActionMenu(
                    options: QuickAction.EdgeTypes.allCases, value: $operation.edgeType, getLabel: { $0.getLabel() })
            }

            if operation.type == .moveToPosition {
                QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
                Spacer()
                UnitValuePicker(
                    unitType: $operation.positionUnitType,
                    ptValue: $operation.position,
                    percentValue: $operation.positionPercent,
                    clipValueX: $operation.positionClipX,
                    clipValueY: $operation.positionClipY,
                    canBeZero: true
                )
            }
            if operation.type == .moveByDistance {
                QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
                Spacer()

                Text("x:")
                ActionNumberField(value: $operation.moveDistanceX)
                Text("y:")
                ActionNumberField(value: $operation.moveDistanceY)
            }
        }
    }
}

struct ResizeOperationEditor: View {
    @Binding var operation: QuickAction.Operation

    var body: some View {
        let actionTypes: [[QuickAction.OperationType]] = [
            [.resizeToMaximize],
            [
                .resizeToHorizontalMaximize,
                .resizeToVerticalMaximize,
            ],
            [
                .resizeToHorizontalHalf,
                .resizeToHorizontalThird,
                .resizeToHorizontalTwoThirds,
            ],
            [
                .resizeToVerticalHalf,
                .resizeToVerticalThird,
                .resizeToVerticalTwoThirds,
            ],
            [.resizeToSize],
        ]

        HStack {
            Text("Resize to")
            QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
            Spacer()
            if operation.type == .resizeToSize {
                UnitValuePicker(
                    unitType: $operation.sizeUnitType,
                    ptValue: $operation.size,
                    percentValue: $operation.sizePercent,
                    clipValueX: $operation.sizeClipX,
                    clipValueY: $operation.sizeClipY,
                    canBeZero: false
                )
            } else {
                SettingsTooltip(tooltip: "This won't change window's position.")
            }
        }
    }
}

struct DisplayOperationEditor: View {
    @Binding var operation: QuickAction.Operation

    var body: some View {
        let actionTypes = QuickAction.OperationType.allCases.filter({ $0.isDisplay() })
        let screens = NSScreen.screens.map({ $0.localizedName })

        HStack {
            Text("Display to")
            QuickActionMenu(options: actionTypes, value: $operation.type, getLabel: { $0.getLabel() })
            Spacer()
            if operation.type == .displayToCustom {
                QuickActionMenu(options: screens, value: $operation.displayName, getRawLabel: { $0 })
            }
        }
    }
}

struct PairOperationEditor: View {
    @Binding var operation: QuickAction.Operation

    var body: some View {
        let options: [(label: LocalizedStringKey, types: [[QuickAction.OperationType]])] = [
            (
                label: "Halves",
                types: [
                    [
                        .moveAndResizeToTopHalf,
                        .moveAndResizeToBottomHalf,
                        .moveAndResizeToLeftHalf,
                        .moveAndResizeToRightHalf,
                    ]
                ]
            ),
            (
                label: "Thirds",
                types: [
                    [
                        .moveAndResizeToTopThird,
                        .moveAndResizeToBottomThird,
                        .moveAndResizeToLeftThird,
                        .moveAndResizeToRightThird,
                    ],
                    [
                        .moveAndResizeToTopTwoThirds,
                        .moveAndResizeToBottomTwoThirds,
                        .moveAndResizeToLeftTwoThirds,
                        .moveAndResizeToRightTwoThirds,
                    ],
                ]
            ),
            (
                label: "Fourths",
                types: [
                    [
                        .moveAndResizeToTopFourth,
                        .moveAndResizeToBottomFourth,
                        .moveAndResizeToLeftFourth,
                        .moveAndResizeToRightFourth,
                    ],
                    [
                        .moveAndResizeToTopThreeFourths,
                        .moveAndResizeToBottomThreeFourths,
                        .moveAndResizeToLeftThreeFourths,
                        .moveAndResizeToRightThreeFourths,
                    ],
                ]
            ),
            (
                label: "Fifths",
                types: [
                    [
                        .moveAndResizeToTopFifth,
                        .moveAndResizeToBottomFifth,
                        .moveAndResizeToLeftFifth,
                        .moveAndResizeToRightFifth,
                    ],
                    [
                        .moveAndResizeToTopTwoFifths,
                        .moveAndResizeToBottomTwoFifths,
                        .moveAndResizeToLeftTwoFifths,
                        .moveAndResizeToRightTwoFifths,
                    ],
                    [
                        .moveAndResizeToTopThreeFifths,
                        .moveAndResizeToBottomThreeFifths,
                        .moveAndResizeToLeftThreeFifths,
                        .moveAndResizeToRightThreeFifths,
                    ],
                    [
                        .moveAndResizeToTopFourFifths,
                        .moveAndResizeToBottomFourFifths,
                        .moveAndResizeToLeftFourFifths,
                        .moveAndResizeToRightFourFifths,
                    ],
                ]
            ),

            (
                label: "Sixths",
                types: [
                    [
                        .moveAndResizeToTopSixth,
                        .moveAndResizeToBottomSixth,
                        .moveAndResizeToLeftSixth,
                        .moveAndResizeToRightSixth,
                    ],
                    [
                        .moveAndResizeToTopFiveSixths,
                        .moveAndResizeToBottomFiveSixths,
                        .moveAndResizeToLeftFiveSixths,
                        .moveAndResizeToRightFiveSixths,
                    ],
                ]
            ),
        ]

        HStack {
            Text("Quick Pair")
            Spacer()
            Text("Set current window to")
            QuickActionMenu(options: options, value: $operation.pairCurrentTo, getLabel: { $0.getLabel() })
            SettingsTooltip(tooltip: "The last window will automatically pair with the current one")
        }
    }
}

struct OperationEditorSelector: View {
    @Binding var operation: QuickAction.Operation

    var body: some View {
        HStack {
            if operation.type.isMoveAndResize() {
                MoveAndResizeOperationEditor(operation: $operation)
            }
            if operation.type.isMove() {
                MoveOperationEditor(operation: $operation)
            }
            if operation.type.isResize() {
                ResizeOperationEditor(operation: $operation)
            }
            if operation.type.isDisplay() {
                DisplayOperationEditor(operation: $operation)
            }
            if operation.type.isPair() {
                PairOperationEditor(operation: $operation)
            }
        }
        .frame(minHeight: 32)
    }
}

struct QuickActionEditor: View {
    @Binding var action: QuickAction.Action

    @State private var selected = Set<QuickAction.Operation.ID>()

    var body: some View {
        ZStack {
            Form {
                Section {
                    TextField("Title", text: $action.name)
                    HStack {
                        Text("Shortcut")
                        Spacer()
                        KeyboardShortcuts.Recorder(for: ShortcutsSlotManager.shared.shortcutName(for: action)) { _ in
                            ShortcutsSlotManager.shared.syncShortcut(for: action)
                        }
                    }
                } header: {
                    Text("Basic")
                        .padding(.leading, -8)
                }

                Section {
                    VStack {
                        if action.operations.isEmpty {
                            PlaceholderView(text: "Click + to add operations")
                        } else {
                            List(selection: $selected) {
                                ForEach($action.operations, id: \.id) { operation in
                                    OperationEditorSelector(operation: operation)
                                        .tag(operation.id)
                                }
                                .onMove { indices, newOffset in
                                    action.operations.move(fromOffsets: indices, toOffset: newOffset)
                                }
                                .onDelete { offset in
                                    action.operations.remove(atOffsets: offset)
                                }
                            }
                            .listStyle(.bordered(alternatesRowBackgrounds: true))
                            .onDeleteCommand(perform: { remove() })
                        }
                        HStack {
                            HStack(spacing: 5) {
                                QuickActionMenu(
                                    options: [
                                        (
                                            label: "Maximize",
                                            types: [
                                                [.moveAndResizeToMaximize]
                                            ]
                                        ),
                                        (
                                            label: "Halves",
                                            types: [
                                                [
                                                    .moveAndResizeToTopHalf,
                                                    .moveAndResizeToBottomHalf,
                                                    .moveAndResizeToLeftHalf,
                                                    .moveAndResizeToRightHalf,
                                                ]
                                            ]
                                        ),
                                        (
                                            label: "Quarters",
                                            types: [
                                                [
                                                    .moveAndResizeToTopLeftQuarter,
                                                    .moveAndResizeToTopRightQuarter,
                                                    .moveAndResizeToBottomLeftQuarter,
                                                    .moveAndResizeToBottomRightQuarter,
                                                ]
                                            ]
                                        ),
                                        (
                                            label: "Thirds",
                                            types: [
                                                [
                                                    .moveAndResizeToTopThird,
                                                    .moveAndResizeToBottomThird,
                                                    .moveAndResizeToLeftThird,
                                                    .moveAndResizeToRightThird,
                                                ],
                                                [
                                                    .moveAndResizeToTopTwoThirds,
                                                    .moveAndResizeToBottomTwoThirds,
                                                    .moveAndResizeToLeftTwoThirds,
                                                    .moveAndResizeToRightTwoThirds,
                                                ],
                                                [
                                                    .moveAndResizeToHorizontalCenterThird,
                                                    .moveAndResizeToVerticalCenterThird,
                                                ],
                                            ]
                                        ),
                                        (
                                            label: "Fourths",
                                            types: [
                                                [
                                                    .moveAndResizeToTopFourth,
                                                    .moveAndResizeToBottomFourth,
                                                    .moveAndResizeToLeftFourth,
                                                    .moveAndResizeToRightFourth,
                                                ],
                                                [
                                                    .moveAndResizeToTopThreeFourths,
                                                    .moveAndResizeToBottomThreeFourths,
                                                    .moveAndResizeToLeftThreeFourths,
                                                    .moveAndResizeToRightThreeFourths,
                                                ],
                                            ]
                                        ),
                                        (
                                            label: "Fifths",
                                            types: [
                                                [
                                                    .moveAndResizeToTopFifth,
                                                    .moveAndResizeToBottomFifth,
                                                    .moveAndResizeToLeftFifth,
                                                    .moveAndResizeToRightFifth,
                                                ],
                                                [
                                                    .moveAndResizeToTopTwoFifths,
                                                    .moveAndResizeToBottomTwoFifths,
                                                    .moveAndResizeToLeftTwoFifths,
                                                    .moveAndResizeToRightTwoFifths,
                                                ],
                                                [
                                                    .moveAndResizeToTopThreeFifths,
                                                    .moveAndResizeToBottomThreeFifths,
                                                    .moveAndResizeToLeftThreeFifths,
                                                    .moveAndResizeToRightThreeFifths,
                                                ],
                                                [
                                                    .moveAndResizeToTopFourFifths,
                                                    .moveAndResizeToBottomFourFifths,
                                                    .moveAndResizeToLeftFourFifths,
                                                    .moveAndResizeToRightFourFifths,
                                                ],
                                            ]
                                        ),

                                        (
                                            label: "Sixths",
                                            types: [
                                                [
                                                    .moveAndResizeToTopSixth,
                                                    .moveAndResizeToBottomSixth,
                                                    .moveAndResizeToLeftSixth,
                                                    .moveAndResizeToRightSixth,
                                                ],
                                                [
                                                    .moveAndResizeToTopFiveSixths,
                                                    .moveAndResizeToBottomFiveSixths,
                                                    .moveAndResizeToLeftFiveSixths,
                                                    .moveAndResizeToRightFiveSixths,
                                                ],
                                            ]
                                        ),
                                        (
                                            label: "Move",
                                            types: [
                                                [
                                                    .moveToCenter,
                                                    .moveToCorner,
                                                    .moveToEdge,
                                                    .moveToPosition,
                                                    .moveByDistance,
                                                ]
                                            ]
                                        ),
                                        (
                                            label: "Resize",
                                            types: [
                                                [.resizeToMaximize],
                                                [
                                                    .resizeToHorizontalHalf,
                                                    .resizeToHorizontalThird,
                                                    .resizeToHorizontalTwoThirds,
                                                ],
                                                [
                                                    .resizeToVerticalHalf,
                                                    .resizeToVerticalThird,
                                                    .resizeToVerticalTwoThirds,
                                                ],
                                                [.resizeToSize],
                                            ]
                                        ),
                                        (
                                            label: "Display",
                                            types: [
                                                [
                                                    .displayToNextScreen,
                                                    .displayToPreviousScreen,
                                                    .displayToCustom,
                                                ]
                                            ]
                                        ),
                                        (
                                            label: "Pair",
                                            types: [
                                                [.pair]
                                            ]
                                        ),
                                        (
                                            label: "Custom Layout",
                                            types: [
                                                [.moveAndResizeToFrame]
                                            ]
                                        ),
                                    ],
                                    value: .constant(QuickAction.OperationType.moveByDistance),
                                    getLabel: { $0.getLabel() },
                                    onClick: { type in
                                        add(type: type)
                                    }
                                )

                                Divider()
                                    .frame(height: 14)
                                    .padding(0)

                                IconButton(
                                    icon: "minus", disabled: selected.isEmpty,
                                    onClick: {
                                        remove()
                                    })
                            }
                            Spacer()
                        }
                        .padding(.horizontal, 5)
                        .padding(.top, -5)
                        .padding(.bottom, 5)
                    }
                    .ignoresSafeArea()
                    .padding(-10)
                } header: {
                    Text("Operations")
                        .padding(.leading, -8)
                }
            }
            .formStyle(.grouped)
            .ignoresSafeArea()
            .padding(.horizontal, -8)
            .padding(.vertical, -4)
            .frame(width: 480)
            .fixedSize(horizontal: false, vertical: true)
        }
    }

    func add(type: QuickAction.OperationType) {
        action.operations.append(QuickAction.Operation(id: UUID().uuidString, type: type))
    }

    func remove() {
        action.operations.removeAll(where: { selected.contains($0.id) })
        selected = []
    }

    @ViewBuilder
    func actionMenu(label: LocalizedStringKey, types: [QuickAction.OperationType]) -> some View {
        if types.count == 1 {
            let actionType = types[0]
            Button(
                action: {
                    add(type: actionType)
                },
                label: {
                    Text(actionType.getLabel())
                })
        } else {
            Menu(label) {
                ForEach(types, id: \.self) { actionType in
                    Button(
                        action: {
                            add(type: actionType)
                        },
                        label: {
                            Text(actionType.getLabel())
                        })
                }
            }
        }
    }

    @ViewBuilder
    func actionMenu(label: LocalizedStringKey, types: [[QuickAction.OperationType]]) -> some View {
        Menu(label) {
            ForEach(types, id: \.self) { itypes in
                ForEach(itypes, id: \.self) { actionType in
                    Button(
                        action: {
                            add(type: actionType)
                        },
                        label: {
                            Text(actionType.getLabel())
                        })
                }
                if types.firstIndex(of: itypes) != types.count - 1 {
                    Divider()
                }
            }
        }
    }
}
