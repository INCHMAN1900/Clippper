import AppKit
//
//  Storage.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/12.
//
import Foundation
import KeyboardShortcuts
import LaunchAtLogin
import SwiftUI

enum ScreenOption: String, Codable, CaseIterable {
    case mouseScreen
    case activeScreen
    case primaryScreen

    func getLabel() -> LocalizedStringKey {
        switch self {
        case .activeScreen:
            return "Screen Containing Active Window"
        case .mouseScreen:
            return "Screen Containing Mouse"
        case .primaryScreen:
            return "Primary Screen"
        }
    }
}

enum SmartPairModeSizing: String, Codable, CaseIterable {
    case maximize
    case matchTheFirst

    func getLabel() -> LocalizedStringKey {
        switch self {
        case .matchTheFirst:
            return "Match the 1st window"
        case .maximize:
            return "Maximize"
        }
    }
}

enum AppLanguage: String, CaseIterable, Identifiable {
    case system = "system"
    case en = "en"
    case zhHans = "zh-Hans"
    case fr = "fr"
    case de = "de"
    case ru = "ru"
    case ja = "ja"
    case ko = "ko"
    case es = "es"
    case pt = "pt"
    case it = "it"

    var id: String { rawValue }

    var locale: Locale {
        if self == .system {
            return .autoupdatingCurrent
        }
        return Locale(identifier: rawValue)
    }

    var nativeName: String {
        switch self {
        case .system:
            return ""
        case .en:
            return "English"
        case .zhHans:
            return "简体中文"
        case .fr:
            return "Français"
        case .de:
            return "Deutsch"
        case .ru:
            return "Русский"
        case .ja:
            return "日本語"
        case .ko:
            return "한국어"
        case .es:
            return "Español"
        case .pt:
            return "Português"
        case .it:
            return "Italiano"
        }
    }
}

class Storage: ObservableObject {
    static let shared = Storage()

    @Published var launchAtLogin = false {
        didSet {
            UserDefaults.standard.setValue(launchAtLogin, forKey: Constants.launchAtLoginKey)
            LaunchAtLogin.isEnabled = launchAtLogin
        }
    }

    @Published var showMenubarIcon = true {
        didSet {
            UserDefaults.standard.setValue(showMenubarIcon, forKey: Constants.showMenubarIconKey)
        }
    }

    @Published var quickFullscreen = false {
        didSet {
            UserDefaults.standard.setValue(quickFullscreen, forKey: Constants.quickFullscreenKey)
        }
    }

    @Published var smartPairMode = false {
        didSet {
            UserDefaults.standard.setValue(smartPairMode, forKey: Constants.smartPairModeKey)
        }
    }

    @Published var smartPairModeSizing = SmartPairModeSizing.maximize {
        didSet {
            UserDefaults.standard.setValue(smartPairModeSizing.rawValue, forKey: Constants.smartPairModeSizingKey)
        }
    }

    @Published var pairWindowLock = false {
        didSet {
            UserDefaults.standard.setValue(pairWindowLock, forKey: Constants.pairWindowLockKey)
        }
    }

    @Published var threeWayPair = false {
        didSet {
            UserDefaults.standard.setValue(threeWayPair, forKey: Constants.threeWayPairKey)
            let enabled = threeWayPair
            Task { @MainActor in
                if enabled {
                    KeyboardShortcuts.enable([.pairFor3])
                } else {
                    KeyboardShortcuts.disable([.pairFor3])
                }
            }
        }
    }

    @Published var quickActionShowScreenOn = Constants.quickActionShowScreenDefault {
        didSet {
            UserDefaults.standard.set(quickActionShowScreenOn.rawValue, forKey: Constants.quickActionShowScreenKey)
        }
    }

    @Published var currentApp: String?
    @Published var currentAppIdentifier: String?

    @Published var showClipInMenubar = false {
        didSet { UserDefaults.standard.setValue(showClipInMenubar, forKey: Constants.showClipInMenubarKey) }
    }
    @Published var showActionsInMenubar = false {
        didSet { UserDefaults.standard.setValue(showActionsInMenubar, forKey: Constants.showActionsInMenubarKey) }
    }

    @Published var useExactCenter = false {
        didSet { UserDefaults.standard.setValue(useExactCenter, forKey: Constants.useExactCenterKey) }
    }

    @Published var language: AppLanguage = .system {
        didSet {
            if language == .system {
                UserDefaults.standard.removeObject(forKey: "AppleLanguages")
            } else {
                UserDefaults.standard.set([language.rawValue], forKey: "AppleLanguages")
            }
        }
    }

    var locale: Locale {
        language.locale
    }

    var localizedBundle: Bundle {
        if language != .system,
            let path = Bundle.main.path(forResource: language.rawValue, ofType: "lproj"),
            let bundle = Bundle(path: path)
        {
            return bundle
        }
        return .main
    }

    private var appActivationObserver: NSObjectProtocol?

    private init() {
        self.launchAtLogin = UserDefaults.standard.bool(forKey: Constants.launchAtLoginKey)

        if UserDefaults.standard.object(forKey: Constants.showMenubarIconKey) == nil {
            UserDefaults.standard.setValue(true, forKey: Constants.showMenubarIconKey)
        }
        self.showMenubarIcon = UserDefaults.standard.bool(forKey: Constants.showMenubarIconKey)
        self.showClipInMenubar = UserDefaults.standard.bool(forKey: Constants.showClipInMenubarKey)
        self.showActionsInMenubar = UserDefaults.standard.bool(forKey: Constants.showActionsInMenubarKey)

        self.useExactCenter = UserDefaults.standard.bool(forKey: Constants.useExactCenterKey)

        self.quickFullscreen = UserDefaults.standard.bool(forKey: Constants.quickFullscreenKey)

        if UserDefaults.standard.object(forKey: Constants.smartPairModeKey) == nil {
            UserDefaults.standard.setValue(true, forKey: Constants.smartPairModeKey)
        }
        self.smartPairMode = UserDefaults.standard.bool(forKey: Constants.smartPairModeKey)

        if let rawValue = UserDefaults.standard.string(forKey: Constants.smartPairModeSizingKey) {
            self.smartPairModeSizing = SmartPairModeSizing(rawValue: rawValue) ?? .maximize
        } else {
            self.smartPairModeSizing = .maximize
        }

        self.pairWindowLock = UserDefaults.standard.bool(forKey: Constants.pairWindowLockKey)
        self.threeWayPair = UserDefaults.standard.bool(forKey: Constants.threeWayPairKey)

        if let rawValue = UserDefaults.standard.string(forKey: Constants.quickActionShowScreenKey) {
            self.quickActionShowScreenOn = ScreenOption(rawValue: rawValue) ?? Constants.quickActionShowScreenDefault
        } else {
            self.quickActionShowScreenOn = Constants.quickActionShowScreenDefault
        }

        if let savedLanguages = UserDefaults.standard.stringArray(forKey: "AppleLanguages"),
            let first = savedLanguages.first,
            let matched = AppLanguage(rawValue: first)
        {
            self.language = matched
        } else {
            self.language = .system
        }

        updateCurrentApp()
        appActivationObserver = NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didActivateApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.updateCurrentApp()
        }
    }

    private func updateCurrentApp() {
        let newApp = Utils.getFrontmostApplicationName()
        let newIdentifier = Utils.getFrontmostApplicationIdentifier()
        if newApp != currentApp {
            currentApp = newApp
        }
        if newIdentifier != currentAppIdentifier {
            currentAppIdentifier = newIdentifier
        }
    }

}
