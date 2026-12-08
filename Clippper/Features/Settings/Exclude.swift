//
//  Exclude.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/17.
//
import SwiftUI

class ApplicationItem: Identifiable {
    var identifier: String
    var name: String
    var icon: NSImage?

    init(identifier: String) {
        self.identifier = identifier
        self.icon = ApplicationItem.getIcon(identifier: identifier)
        self.name = ApplicationItem.getApplicationName(identifier: identifier)
    }

    static func getApplicationName(identifier: String) -> String {
        if let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: identifier) {
            return url.deletingPathExtension().lastPathComponent
        }
        return identifier.split(separator: ".").last.map(String.init) ?? identifier
    }

    static func getIcon(identifier: String) -> NSImage? {
        if let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: identifier) {
            let appFile = String(url.path(percentEncoded: false))
            return NSWorkspace.shared.icon(forFile: appFile)
        }

        return nil
    }
}

struct Exclude: View {
    @AppStorage(Constants.clipExcludeKey) var excludes = Constants.clipExcludeDefaults

    @State var selected = Set<ApplicationItem.ID>()
    @State var isFileImporterPresent = false
    @State var excludeItems: [ApplicationItem] = []

    var body: some View {
        VStack {
            Text("Clippper will ignore operations on these applications")
                .foregroundStyle(.secondary)
                .font(.system(size: 12))
                .padding(.bottom, 8)
            List(excludeItems, selection: $selected) { item in
                HStack(spacing: 8) {
                    if let icon = item.icon {
                        Image(nsImage: icon)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                    } else {
                        Image(systemName: "gear")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
                    }
                    Text(item.name)
                    Spacer()
                }
                .padding(.vertical, 2)
                .contentShape(Rectangle())
                .contextMenu(menuItems: {
                    Button(
                        action: {
                            remove(identifier: item.identifier)
                        },
                        label: {
                            Text("Delete")
                        })
                })
                .tag(item.id)
            }
            .listStyle(.bordered(alternatesRowBackgrounds: true))
            .frame(height: 240)
            .onDeleteCommand(perform: {
                remove()
            })
            HStack {
                AddRemoveBar(
                    addDisabled: false,
                    removeDisabled: selected.count == 0,
                    onAdd: {
                        isFileImporterPresent.toggle()
                    },
                    onRemove: {
                        remove()
                    }
                )
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .fileImporter(
            isPresented: $isFileImporterPresent,
            allowedContentTypes: [.applicationBundle],
            allowsMultipleSelection: true,
            onCompletion: { result in
                switch result {
                case .success(let urls):
                    for url in urls {
                        if let bundle = Bundle(url: url),
                            let identifier = bundle.bundleIdentifier
                        {
                            if excludes.contains(identifier) {
                                continue
                            }
                            excludes.append(identifier)
                        }
                    }
                    refresh()
                case .failure:
                    break
                }
            }
        )
        .onAppear {
            refresh()
        }
        .onChangeCompatible(
            of: excludes,
            perform: {
                let items = excludeItems.map({ $0.identifier })
                let filtered = excludes.filter({ !Constants.clipExcludeHides.contains($0) })
                if items.allSatisfy({ filtered.contains($0) }) && filtered.allSatisfy({ items.contains($0) }) {
                    return
                }
                refresh()
            })
    }

    func remove(identifier: String) {
        if let item = excludeItems.first(where: { identifier == $0.identifier }),
            let index = excludes.firstIndex(of: item.identifier)
        {
            excludes.remove(at: index)
        }
        refresh()
    }

    func remove() {
        for id in selected {
            if let item = excludeItems.first(where: { id == $0.id }),
                let index = excludes.firstIndex(of: item.identifier)
            {
                excludes.remove(at: index)
            }
        }
        refresh()
    }

    func refresh() {
        selected = []
        excludeItems =
            excludes
            .filter({ !Constants.clipExcludeHides.contains($0) })
            .map({ ApplicationItem(identifier: $0) })
    }
}

#Preview {
    Exclude()
}
