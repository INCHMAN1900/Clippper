//
//  Preference.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/11.
//
import SwiftUI

struct SettingsRowView<Label: View, Control: View>: View {
    var label: () -> Label
    var control: () -> Control

    var body: some View {
        HStack {
            HStack(content: label)
                .frame(width: 260, alignment: .trailing)
            HStack(content: control)
                .frame(alignment: .leading)
            Spacer()
        }
        .padding(.vertical, 2)
    }
}

struct SettingsTooltip<Content: View>: View {
    var systemName = "info.circle.fill"
    @ViewBuilder var content: () -> Content

    @State private var isPresent = false

    init(systemName: String = "info.circle.fill", @ViewBuilder content: @escaping () -> Content) {
        self.systemName = systemName
        self.content = content
    }

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 16))
            .contentShape(Circle())
            .popover(
                isPresented: $isPresent,
                content: {
                    content()
                        .font(nil)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                }
            )
            .onTapGesture {
                isPresent.toggle()
            }
    }
}

extension SettingsTooltip where Content == Text {
    init(systemName: String = "info.circle.fill", tooltip: LocalizedStringKey) {
        self.init(systemName: systemName) {
            Text(tooltip)
        }
    }
}

struct General: View {
    @StateObject var storage = Storage.shared

    var body: some View {
        VStack {
            SettingsRowView(
                label: {
                    Text("Launch at Login:")
                },
                control: {
                    Toggle(isOn: $storage.launchAtLogin, label: {})
                })
            SettingsRowView(
                label: {
                    Text("Show Menu Bar Icon:")
                },
                control: {
                    Toggle(isOn: $storage.showMenubarIcon, label: {})
                })
            SettingsRowView(
                label: {
                    Text("Clip from Menu Bar:")
                },
                control: {
                    Toggle(
                        isOn: $storage.showClipInMenubar,
                        label: {
                            Text("Show clip operations in the menu bar.")
                                .foregroundStyle(.secondary)
                                .font(.system(size: 11.5))
                                .padding(.leading, 2)
                        })
                })
            SettingsRowView(
                label: {
                    Text("Quick Maximize:")
                },
                control: {
                    HStack {
                        Toggle(
                            isOn: $storage.quickFullscreen,
                            label: {
                                Text("Double tap Fn key to maximize.")
                                    .foregroundStyle(.secondary)
                                    .font(.system(size: 11.5))
                                    .padding(.leading, 2)
                            })
                    }
                })
            SettingsRowView(
                label: {
                    Text("Language:")
                },
                control: {
                    HStack {
                        Picker(selection: $storage.language, label: EmptyView()) {
                            ForEach(AppLanguage.allCases) { lang in
                                if lang == .system {
                                    Text("System Default").tag(lang)
                                } else {
                                    Text(verbatim: lang.nativeName).tag(lang)
                                }
                            }
                        }
                        Spacer()
                    }
                })
            SettingsRowView(
                label: {
                    Text("Update:")
                },
                control: {
                    HStack {
                        Button(
                            action: {
                                if let url = URL(string: Constants.releasesURL) {
                                    NSWorkspace.shared.open(url)
                                }
                            },
                            label: {
                                Text("View Releases")
                            })
                        HStack(spacing: 2) {
                            let version =
                                Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "$VERSION"
                            let buildNo = "\(Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "$BUILD_NO")"
                            Text("v\(version) (\(buildNo))")
                        }
                        .foregroundStyle(.gray)
                        .font(.system(size: 11.5))
                    }
                })
        }
    }
}

#Preview {
    General()
}
