//
//  LaunchLayoutItemView.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/29.
//
import SwiftUI

struct LaunchLayoutItemView: View {
    @Binding var launchLayout: LaunchLayoutItem

    @State private var editing = false
    @State private var selectedApps = Set<String>()
    @State private var selected = Set<QuickAction.Operation.ID>()
    @State private var observer: Any? = nil

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                ForEach(
                    launchLayout.identifiers, id: \.self,
                    content: { identifier in
                        ApplicationItemView(identifier: identifier)
                    })
            }
            .padding(.vertical, 4)
            Spacer()
            Button(
                "Edit",
                action: {
                    editing = true
                })
        }
        .sheet(
            isPresented: $editing,
            content: {
                Form {
                    Section {
                        VStack {
                            if launchLayout.identifiers.count == 0 {
                                PlaceholderView(text: "Click + to add apps")
                            } else {
                                List(selection: $selectedApps) {
                                    ForEach($launchLayout.identifiers, id: \.self) { identifier in
                                        ApplicationItemView(identifier: identifier.wrappedValue)
                                            .tag(identifier.wrappedValue)
                                            .padding(.vertical, 4)
                                    }
                                    .onMove { indices, newOffset in
                                        launchLayout.identifiers.move(fromOffsets: indices, toOffset: newOffset)
                                    }
                                    .onDelete { offset in
                                        launchLayout.identifiers.remove(atOffsets: offset)
                                    }
                                }
                                .listStyle(.bordered(alternatesRowBackgrounds: true))
                                .onDeleteCommand(perform: {
                                    launchLayout.identifiers.removeAll(where: { selectedApps.contains($0) })
                                })
                            }
                            HStack {
                                AddRemoveBar(
                                    addDisabled: false,
                                    removeDisabled: selectedApps.count == 0,
                                    onAdd: {
                                        let urls = NSOpenPanel.selectFiles(of: [.application], multiple: true)
                                        var newIdentifiers = Set<String>()
                                        for url in urls {
                                            if let identifier = Bundle(url: url)?.bundleIdentifier,
                                                !launchLayout.identifiers.contains(identifier)
                                            {
                                                newIdentifiers.insert(identifier)
                                            }
                                        }
                                        if newIdentifiers.count > 0 {
                                            launchLayout.identifiers.append(contentsOf: newIdentifiers)
                                        }
                                    },
                                    onRemove: {
                                        launchLayout.identifiers.removeAll(where: { selectedApps.contains($0) })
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
                        Text("Apps")
                            .padding(.leading, -8)
                    }

                    Section {
                        Picker(
                            "Run layout on", selection: $launchLayout.frequency,
                            content: {
                                ForEach(
                                    LaunchLayoutFrequency.allCases, id: \.rawValue,
                                    content: { option in
                                        Text(option.getLabel())
                                            .tag(option)
                                    })
                            })
                    } header: {
                        Text("Configuration")
                            .padding(.leading, -8)
                    }

                    Section {
                        VStack {
                            if launchLayout.operations.isEmpty {
                                PlaceholderView(text: "Click + to add operations")
                            } else {
                                List(selection: $selected) {
                                    ForEach($launchLayout.operations, id: \.id) { operation in
                                        OperationEditorSelector(operation: operation)
                                            .tag(operation.id)
                                    }
                                    .onMove { indices, newOffset in
                                        launchLayout.operations.move(fromOffsets: indices, toOffset: newOffset)
                                    }
                                    .onDelete { offset in
                                        launchLayout.operations.remove(atOffsets: offset)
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
                        Text("Layout")
                            .padding(.leading, -8)
                    }
                }
                .formStyle(.grouped)
                .ignoresSafeArea()
                .padding(.horizontal, -8)
                .padding(.vertical, -4)
                .fixedSize(horizontal: false, vertical: true)
                .frame(width: 480)
            }
        )
        .onChangeCompatible(
            of: editing,
            perform: {
                if !editing {
                    selectedApps.removeAll()
                    selected.removeAll()
                }
            }
        )
        .onAppear {
            observer = NotificationCenter.default.addObserver(
                forName: .editLaunchLayout, object: nil, queue: OperationQueue.main,
                using: { notification in
                    if let id = notification.userInfo?["id"] as? String,
                        id == launchLayout.id
                    {
                        self.editing = true
                    }
                })
        }
        .onDisappear {
            if let observer {
                NotificationCenter.default.removeObserver(observer)
                self.observer = nil
            }
        }
    }

    func add(type: QuickAction.OperationType) {
        launchLayout.operations.append(QuickAction.Operation(id: UUID().uuidString, type: type))
    }

    func remove() {
        launchLayout.operations.removeAll(where: { selected.contains($0.id) })
        selected = []
    }
}
