//
//  Settings.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/26.
//
import SwiftUI

enum SettingTab {
    case general
    case clip
    case shortcuts
    case actions
    case automation
    case exclude
    case experimental
    case about
}

let SettingWindowWidth: CGFloat = 600

private struct SettingsWindowConfigurator: NSViewRepresentable {
    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async {
            view.window?.titlebarSeparatorStyle = .line
        }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        DispatchQueue.main.async {
            nsView.window?.titlebarSeparatorStyle = .line
        }
    }
}

struct SettingLayout<Content: View>: View {
    var content: () -> Content

    var body: some View {
        VStack {
            content()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .frame(width: SettingWindowWidth)
    }
}

struct SettingView: View {
    @State var selection: SettingTab = .general

    var body: some View {
        TabView(
            selection: $selection,
            content: {
                SettingLayout {
                    General()
                }
                .tabItem {
                    Image(systemName: "gear")
                    Text("General")
                }
                .tag(SettingTab.general)
                SettingLayout {
                    Clips()
                }
                .tabItem {
                    Image(systemName: "square.dashed.inset.filled")
                    Text("Clips")
                }
                .tag(SettingTab.clip)
                Shortcuts()
                    .tabItem {
                        Image(systemName: "command.square")
                        Text("Shortcuts")
                    }
                    .tag(SettingTab.shortcuts)
                Actions()
                    .tabItem {
                        Image(systemName: "bolt.ring.closed")
                        Text("Actions")
                    }
                    .tag(SettingTab.actions)
                Automation()
                    .tabItem {
                        Image(systemName: "light.beacon.max")
                        Text("Automation")
                    }
                    .tag(SettingTab.automation)
                SettingLayout {
                    Exclude()
                }
                .tabItem {
                    Image(systemName: "hand.raised.slash")
                    Text("Exclude")
                }
                .tag(SettingTab.exclude)
                SettingLayout {
                    Advanced()
                }
                .tabItem {
                    Image(systemName: "lightbulb.min")
                    Text("Advanced")
                }
                .tag(SettingTab.experimental)
                SettingLayout {
                    About()
                }
                .tabItem {
                    Image(systemName: "info.circle")
                    Text("About")
                }
                .tag(SettingTab.about)
            }
        )
        .background(SettingsWindowConfigurator())
        .onReceive(NotificationCenter.default.publisher(for: .openSettingTab)) { notification in
            guard let tab = notification.userInfo?["tab"] as? SettingTab else {
                return
            }
            selection = tab
        }
    }
}

#Preview {
    SettingView()
}
