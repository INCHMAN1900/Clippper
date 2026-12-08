//
//  Welcome.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/22.
//

import KeyboardShortcuts
import SwiftUI

struct WelcomeTitle: View {
    var title: LocalizedStringKey
    var subtitle: LocalizedStringKey?

    var body: some View {
        VStack {
            Text(title)
                .font(.system(size: 32))
                .padding(.bottom, 8)
            if let subtitle {
                Text(subtitle)
                    .foregroundStyle(Color(nsColor: .textColor).opacity(0.75))
            }
        }
    }
}

struct FirstPage: View {
    var goNext: (() -> Void)?

    @StateObject private var storage = Storage.shared

    var body: some View {
        VStack {
            Image("AppIconImage", bundle: nil)
                .resizable()
                .scaledToFit()
                .frame(width: 128, height: 128)
                .shadow(radius: 12)
            Text("Clippper")
                .font(.system(size: 32))
                .fontWeight(.semibold)

            Text("Manage window layouts with less effort but more efficiency")
                .padding(.top, 12)
            Spacer()
            Button("Start Tutorial") {
                goNext?()
            }
            .frame(width: 160)
            .keyboardShortcut(.defaultAction)
        }
    }
}

struct SecondPage: View {
    var goBack: (() -> Void)?
    var goNext: (() -> Void)?

    @State var showShortcuts = false

    var body: some View {
        VStack {
            WelcomeTitle(title: "Clips", subtitle: "Use clips to adjust window size and position")
            Spacer()
            if !showShortcuts {
                VStack(alignment: .leading) {
                    Text("ClipsNote")
                        .lineSpacing(4)
                }
                .padding(.horizontal, 16)

                Button("Show Me Shortcuts") {
                    showShortcuts = true
                }
                .padding(.top, 96)
            }
            if showShortcuts {
                VStack {
                    SettingsRowView(
                        label: {
                            Text("Up")
                        },
                        control: {
                            KeyboardShortcuts.Recorder(for: .clipUp)
                        })
                    SettingsRowView(
                        label: {
                            Text("Down")
                        },
                        control: {
                            KeyboardShortcuts.Recorder(for: .clipDown)
                        })
                    SettingsRowView(
                        label: {
                            Text("Left")
                        },
                        control: {
                            KeyboardShortcuts.Recorder(for: .clipLeft)
                        })
                    SettingsRowView(
                        label: {
                            Text("Right")
                        },
                        control: {
                            KeyboardShortcuts.Recorder(for: .clipRight)
                        })
                }
                .offset(x: -50)
            }
            Spacer()
            HStack {
                Button("Manage Clips") {
                    ClippperAppDelegate.instance?.showPane(pane: .clip)
                }
                Spacer()
                Button("Back") {
                    goBack?()
                }
                Button("Next") {
                    goNext?()
                }
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 16)
        }
    }
}

struct ThirdPage: View {
    var goBack: (() -> Void)?
    var goNext: (() -> Void)?

    var body: some View {
        VStack {
            WelcomeTitle(title: "Move", subtitle: "Use shortcuts to move your window")
            Spacer()
            VStack {
                SettingsRowView(
                    label: {
                        Text("Upward")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .moveUp)
                    })
                SettingsRowView(
                    label: {
                        Text("Downward")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .moveDown)
                    })
                SettingsRowView(
                    label: {
                        Text("Leftward")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .moveLeft)
                    })
                SettingsRowView(
                    label: {
                        Text("Rightward")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .moveRight)
                    })
            }
            .offset(x: -50)
            Spacer()
            HStack {
                Button("Manage Shortcuts") {
                    ClippperAppDelegate.instance?.showPane(pane: .shortcuts)
                }
                Spacer()
                Button("Back") {
                    goBack?()
                }
                Button("Next") {
                    goNext?()
                }
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 16)
        }
    }
}

struct FourthPage: View {
    var goBack: (() -> Void)?
    var goNext: (() -> Void)?

    @State var observer: Any?
    @State var success = false

    var body: some View {
        VStack {
            WelcomeTitle(title: "Pair Mode", subtitle: "This makes everything easier!")
            Spacer()
            if success {
                Text("Hooray! 🎉")
                    .font(.system(size: 24))
                    .padding(.bottom, 8)
                Text("In fact, pair mode works for any size.")
                    .padding(.bottom, 4)
                Text("Try to adjust the width of this window to make another pair.")
            } else {
                VStack(alignment: .leading) {
                    HStack {
                        Text("1.")
                            .frame(width: 14, alignment: .trailing)
                        HStack {
                            Button("Click here") {
                                LayoutManager.shared.setLayoutFor(operation: .RightHalf)
                            }
                            Text("to place this window to the right")
                        }
                        .padding(.leading, 1)
                    }
                    .padding(.bottom, 5)
                    HStack {
                        Text("2.")
                            .frame(width: 14, alignment: .trailing)
                        Text("Switch to another resizable window")
                    }
                    .padding(.bottom, 6)
                    HStack {
                        Text("3.").frame(width: 14, alignment: .trailing)
                        Text("Use the shortcut below to pair these two windows together")
                    }
                }
                VStack {
                    SettingsRowView(
                        label: {
                            Text("")
                        },
                        control: {
                            KeyboardShortcuts.Recorder(for: .pair)
                        }
                    )
                    .offset(x: -75)
                }
                .padding(.top, 16)
            }
            Spacer()
            HStack {
                Button("Manage Shortcuts") {
                    ClippperAppDelegate.instance?.showPane(pane: .shortcuts)
                }
                Spacer()
                Button("Back") {
                    goBack?()
                }
                Button("Next") {
                    goNext?()
                }
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 16)
        }
        .onAppear {
            observer = NotificationCenter.default.addObserver(
                forName: .pairWindow, object: nil, queue: OperationQueue.main,
                using: { notification in
                    self.success = true
                })
        }
        .onDisappear {
            if let observer {
                NotificationCenter.default.removeObserver(observer)
            }
        }
    }
}

struct FifthPage: View {
    var goBack: (() -> Void)?
    var goNext: (() -> Void)?

    var body: some View {
        VStack {
            VStack {
                Text("More Operations")
                    .font(.system(size: 32))
                    .padding(.bottom, 20)
                Text("There are more operations you can use to control your window")
            }
            Spacer()
            VStack {
                SettingsRowView(
                    label: {
                        Text("Fullscreen")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .maximize)
                    })
                SettingsRowView(
                    label: {
                        Text("Center")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .center)
                    })
                SettingsRowView(
                    label: {
                        Text("Restore")
                    },
                    control: {
                        KeyboardShortcuts.Recorder(for: .restore)
                    })
            }
            .offset(x: -50)
            VStack {
                Text("......")
                    .opacity(0.7)
            }
            Spacer()
            HStack {
                Button("Manage Shortcuts") {
                    ClippperAppDelegate.instance?.showPane(pane: .shortcuts)
                }
                Spacer()
                Button("Back") {
                    goBack?()
                }
                Button("Next") {
                    goNext?()
                }
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 16)
        }
    }
}

struct FinishPage: View {
    var body: some View {
        VStack {
            WelcomeTitle(title: "Congratulations 🎉", subtitle: nil)
            Spacer()
            Text("Now everything is ready! Enjoy clipping!")
                .padding(.vertical, 24)
            VStack(spacing: 16) {
                Button("Open Settings") {
                    ClippperAppDelegate.instance?.showPane()
                    WelcomeWindowController.shared.close()
                }
                .frame(width: 140)
                Button("Close") {
                    WelcomeWindowController.shared.close()
                }
                .frame(width: 140)
            }
            Spacer()
            HStack { }.frame(height: 36)
        }
    }
}

struct Welcome: View {
    @State var currentPage = 1

    var body: some View {
        HStack {
            Spacer()
            VStack {
                if currentPage == 1 {
                    FirstPage(goNext: { currentPage += 1 })
                }
                if currentPage == 2 {
                    SecondPage(goBack: { currentPage -= 1 }, goNext: { currentPage += 1 })
                }
                if currentPage == 3 {
                    ThirdPage(goBack: { currentPage -= 1 }, goNext: { currentPage += 1 })
                }
                if currentPage == 4 {
                    FourthPage(goBack: { currentPage -= 1 }, goNext: { currentPage += 1 })
                }
                if currentPage == 5 {
                    FifthPage(goBack: { currentPage -= 1 }, goNext: { currentPage += 1 })
                }
                if currentPage == 6 {
                    FinishPage()
                }
            }
            .padding(.top, 4)
            .padding(.bottom, 16)
            .frame(minWidth: 480, minHeight: 400)
            Spacer()
                .frame(width: 0)
        }
    }
}

#Preview {
    Welcome()
}
