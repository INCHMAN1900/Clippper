//
//  LaunchLayoutView.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/29.
//
import SwiftUI

struct LaunchLayoutView: View {
    @StateObject private var storage = Storage.shared
    @AppStorage(Constants.launchLayoutKey) private var launchLayouts = [LaunchLayoutItem]()

    @State private var selected = Set<LaunchLayoutItem.ID>()

    var body: some View {
        Section {
            VStack {
                if launchLayouts.count == 0 {
                    PlaceholderView(text: "Click + to add launch layout for apps")
                } else {
                    List(selection: $selected) {
                        ForEach($launchLayouts, id: \.id) { item in
                            LaunchLayoutItemView(launchLayout: item)
                                .tag(item.id)
                        }
                        .onMove { indices, newOffset in
                            launchLayouts.move(fromOffsets: indices, toOffset: newOffset)
                        }
                        .onDelete { offsets in
                            launchLayouts.remove(atOffsets: offsets)
                        }
                    }
                    .listStyle(.bordered(alternatesRowBackgrounds: true))
                    .onDeleteCommand(perform: { removeSelected() })
                }

                HStack {
                    AddRemoveBar(
                        addDisabled: false,
                        removeDisabled: selected.count == 0,
                        onAdd: { addLaunchLayouts() },
                        onRemove: { removeSelected() }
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
            Text("Launch with Layout")
                .padding(.leading, -8)
        }
    }

    func addLaunchLayouts() {
        let urls = NSOpenPanel.selectFiles(of: [.application], multiple: true)
        var identifiers = Set<String>()
        for url in urls {
            if let identifier = Bundle(url: url)?.bundleIdentifier {
                identifiers.insert(identifier)
            }
        }
        if identifiers.count > 0 {
            let item = LaunchLayoutItem(identifiers: identifiers)
            launchLayouts.append(item)

            DispatchQueue.main.asyncAfter(
                deadline: .now() + 0.1,
                execute: {
                    NotificationCenter.default.post(name: .editLaunchLayout, object: nil, userInfo: ["id": item.id])
                })
        }
    }

    func removeSelected() {
        launchLayouts.removeAll(where: { selected.contains($0.id) })
    }
}
