//
//  LaunchLayoutItem.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/8/26.
//
import SwiftUI

enum LaunchLayoutFrequency: String, Codable, CaseIterable {
    case firstWindow
    case everyWindow

    func getLabel() -> LocalizedStringKey {
        switch self {
        case .firstWindow:
            return "The first window"
        case .everyWindow:
            return "Every window"
        }
    }
}

struct LaunchLayoutItem: Identifiable, Codable {
    var id: String
    var identifiers: [String]
    var frequency: LaunchLayoutFrequency
    var operations: [QuickAction.Operation]

    init(identifiers: Set<String>) {
        self.id = UUID().uuidString
        self.identifiers = Array(identifiers)
        self.frequency = .firstWindow
        self.operations = []
    }
}
