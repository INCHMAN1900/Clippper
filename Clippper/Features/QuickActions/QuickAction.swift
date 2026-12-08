//
//  Action.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/25.
//
import Foundation
import KeyboardShortcuts
import SwiftUI

class QuickAction {
    enum OperationType: String, Codable, CaseIterable {
        case moveAndResizeToMaximize
        case moveAndResizeToTopHalf
        case moveAndResizeToBottomHalf
        case moveAndResizeToLeftHalf
        case moveAndResizeToRightHalf
        case moveAndResizeToTopThird
        case moveAndResizeToTopTwoThirds
        case moveAndResizeToBottomThird
        case moveAndResizeToBottomTwoThirds
        case moveAndResizeToLeftThird
        case moveAndResizeToLeftTwoThirds
        case moveAndResizeToRightThird
        case moveAndResizeToRightTwoThirds
        case moveAndResizeToHorizontalCenterThird
        case moveAndResizeToVerticalCenterThird
        case moveAndResizeToTopLeftQuarter
        case moveAndResizeToTopRightQuarter
        case moveAndResizeToBottomLeftQuarter
        case moveAndResizeToBottomRightQuarter
        case moveAndResizeToTopFourth
        case moveAndResizeToBottomFourth
        case moveAndResizeToLeftFourth
        case moveAndResizeToRightFourth
        case moveAndResizeToTopThreeFourths
        case moveAndResizeToBottomThreeFourths
        case moveAndResizeToLeftThreeFourths
        case moveAndResizeToRightThreeFourths
        case moveAndResizeToTopFifth
        case moveAndResizeToBottomFifth
        case moveAndResizeToLeftFifth
        case moveAndResizeToRightFifth
        case moveAndResizeToTopTwoFifths
        case moveAndResizeToBottomTwoFifths
        case moveAndResizeToLeftTwoFifths
        case moveAndResizeToRightTwoFifths
        case moveAndResizeToTopThreeFifths
        case moveAndResizeToBottomThreeFifths
        case moveAndResizeToLeftThreeFifths
        case moveAndResizeToRightThreeFifths
        case moveAndResizeToTopFourFifths
        case moveAndResizeToBottomFourFifths
        case moveAndResizeToLeftFourFifths
        case moveAndResizeToRightFourFifths
        case moveAndResizeToTopSixth
        case moveAndResizeToBottomSixth
        case moveAndResizeToLeftSixth
        case moveAndResizeToRightSixth
        case moveAndResizeToTopFiveSixths
        case moveAndResizeToBottomFiveSixths
        case moveAndResizeToLeftFiveSixths
        case moveAndResizeToRightFiveSixths
        case moveAndResizeToFrame

        case moveToCenter
        case moveToCorner
        case moveToEdge
        case moveToPosition
        case moveByDistance

        case resizeToMaximize
        case resizeToHorizontalMaximize
        case resizeToVerticalMaximize
        case resizeToHorizontalHalf
        case resizeToVerticalHalf
        case resizeToHorizontalThird
        case resizeToVerticalThird
        case resizeToHorizontalTwoThirds
        case resizeToVerticalTwoThirds
        case resizeToSize

        case displayToNextScreen
        case displayToPreviousScreen
        case displayToCustom

        case pair

        func isMoveAndResize() -> Bool {
            self.rawValue.hasPrefix("moveAndResize")
        }
        func isMove() -> Bool {
            self.rawValue.hasPrefix("move") && !self.rawValue.hasPrefix("moveAndResize")
        }
        func isResize() -> Bool {
            self.rawValue.hasPrefix("resize")
        }
        func isDisplay() -> Bool {
            self.rawValue.hasPrefix("display")
        }
        func isPair() -> Bool {
            self.rawValue.hasPrefix("pair")
        }

        func getLabel() -> LocalizedStringKey {
            switch self {
            case .moveAndResizeToMaximize:
                return "Maximize"
            case .moveAndResizeToTopHalf:
                return "Top Half"
            case .moveAndResizeToBottomHalf:
                return "Bottom Half"
            case .moveAndResizeToLeftHalf:
                return "Left Half"
            case .moveAndResizeToRightHalf:
                return "Right Half"
            case .moveAndResizeToTopThird:
                return "Top Third"
            case .moveAndResizeToTopTwoThirds:
                return "Top Two Thirds"
            case .moveAndResizeToBottomThird:
                return "Bottom Third"
            case .moveAndResizeToBottomTwoThirds:
                return "Bottom Two Thirds"
            case .moveAndResizeToLeftThird:
                return "Left Third"
            case .moveAndResizeToLeftTwoThirds:
                return "Left Two Thirds"
            case .moveAndResizeToRightThird:
                return "Right Third"
            case .moveAndResizeToRightTwoThirds:
                return "Right Two Thirds"
            case .moveAndResizeToHorizontalCenterThird:
                return "Horizontal Center Third"
            case .moveAndResizeToVerticalCenterThird:
                return "Vertical Center Third"
            case .moveAndResizeToTopLeftQuarter:
                return "Top Left Quarter"
            case .moveAndResizeToTopRightQuarter:
                return "Top Right Quarter"
            case .moveAndResizeToBottomLeftQuarter:
                return "Bottom Left Quarter"
            case .moveAndResizeToBottomRightQuarter:
                return "Bottom Right Quarter"
            case .moveAndResizeToTopFourth:
                return "Top 1/4"
            case .moveAndResizeToBottomFourth:
                return "Bottom 1/4"
            case .moveAndResizeToLeftFourth:
                return "Left 1/4"
            case .moveAndResizeToRightFourth:
                return "Right 1/4"
            case .moveAndResizeToTopThreeFourths:
                return "Top 3/4"
            case .moveAndResizeToBottomThreeFourths:
                return "Bottom 3/4"
            case .moveAndResizeToLeftThreeFourths:
                return "Left 3/4"
            case .moveAndResizeToRightThreeFourths:
                return "Right 3/4"
            case .moveAndResizeToTopFifth:
                return "Top 1/5"
            case .moveAndResizeToBottomFifth:
                return "Bottom 1/5"
            case .moveAndResizeToLeftFifth:
                return "Left 1/5"
            case .moveAndResizeToRightFifth:
                return "Right 1/5"
            case .moveAndResizeToTopTwoFifths:
                return "Top 2/5"
            case .moveAndResizeToBottomTwoFifths:
                return "Bottom 2/5"
            case .moveAndResizeToLeftTwoFifths:
                return "Left 2/5"
            case .moveAndResizeToRightTwoFifths:
                return "Right 2/5"
            case .moveAndResizeToTopThreeFifths:
                return "Top 3/5"
            case .moveAndResizeToBottomThreeFifths:
                return "Bottom 3/5"
            case .moveAndResizeToLeftThreeFifths:
                return "Left 3/5"
            case .moveAndResizeToRightThreeFifths:
                return "Right 3/5"
            case .moveAndResizeToTopFourFifths:
                return "Top 4/5"
            case .moveAndResizeToBottomFourFifths:
                return "Bottom 4/5"
            case .moveAndResizeToLeftFourFifths:
                return "Left 4/5"
            case .moveAndResizeToRightFourFifths:
                return "Right 4/5"
            case .moveAndResizeToTopSixth:
                return "Top 1/6"
            case .moveAndResizeToBottomSixth:
                return "Bottom 1/6"
            case .moveAndResizeToLeftSixth:
                return "Left 1/6"
            case .moveAndResizeToRightSixth:
                return "Right 1/6"
            case .moveAndResizeToTopFiveSixths:
                return "Top 5/6"
            case .moveAndResizeToBottomFiveSixths:
                return "Bottom 5/6"
            case .moveAndResizeToLeftFiveSixths:
                return "Left 5/6"
            case .moveAndResizeToRightFiveSixths:
                return "Right 5/6"
            case .moveAndResizeToFrame:
                return "Custom Layout"

            case .moveToCenter:
                return "Center"
            case .moveToCorner:
                return "Corner"
            case .moveToEdge:
                return "Edge"
            case .moveToPosition:
                return "Custom Position"
            case .moveByDistance:
                return "Custom Distance"

            case .resizeToMaximize:
                return "Maximize"
            case .resizeToHorizontalMaximize:
                return "Horizontal Maximize"
            case .resizeToVerticalMaximize:
                return "Vertical Maximize"
            case .resizeToHorizontalHalf:
                return "Horizontal Half"
            case .resizeToVerticalHalf:
                return "Vertical Half"
            case .resizeToHorizontalThird:
                return "Horizontal Third"
            case .resizeToVerticalThird:
                return "Vertical Third"
            case .resizeToHorizontalTwoThirds:
                return "Horizontal Two Thirds"
            case .resizeToVerticalTwoThirds:
                return "Vertical Two Thirds"
            case .resizeToSize:
                return "Custom Size"

            case .displayToNextScreen:
                return "Next Screen"
            case .displayToPreviousScreen:
                return "Previous Screen"
            case .displayToCustom:
                return "Custom"

            case .pair:
                return "Quick Pair"
            }
        }
    }
    enum UnitTypes: String, Equatable, Codable, CaseIterable {
        case clip
        case percent
        case px

        func getLabel() -> LocalizedStringKey {
            if self == .percent {
                return "%"
            }
            if self == .px {
                return "pt"
            }
            if self == .clip {
                return "clip"
            }
            return ""
        }
    }
    enum ResizeTypes: String, Codable, CaseIterable {
        case size
        case maxmize
    }
    enum DisplayTypes: String, Codable, CaseIterable {
        case next
        case prev
    }
    enum CornerTypes: String, Codable, CaseIterable {
        case topLeft
        case topRight
        case bottomLeft
        case bottomRight

        func getLabel() -> LocalizedStringKey {
            switch self {
            case .topLeft:
                return "Top Left Corner"
            case .topRight:
                return "Top Right Corner"
            case .bottomLeft:
                return "Bottom Left Corner"
            case .bottomRight:
                return "Bottom Right Corner"
            }
        }
    }
    enum EdgeTypes: String, Codable, CaseIterable {
        case top
        case bottom
        case left
        case right

        func getLabel() -> LocalizedStringKey {
            switch self {
            case .top:
                return "Top Edge"
            case .bottom:
                return "Bottom Edge"
            case .left:
                return "Left Edge"
            case .right:
                return "Right Edge"
            }
        }
    }

    struct Operation: Identifiable, Codable, Equatable {
        var id: String
        var type: OperationType
        var resizeType: ResizeTypes = .maxmize
        var cornerType: CornerTypes = .topLeft
        var positionUnitType: UnitTypes = .clip
        var sizeUnitType: UnitTypes = .clip
        var edgeType: EdgeTypes = .top

        var position: CGSize = .zero
        var positionPercent: CGSize = .zero
        var positionClipX = Clip(numerator: 1, denominator: 2)
        var positionClipY = Clip(numerator: 1, denominator: 2)

        var size: CGSize = .init(width: 800, height: 600)
        var sizePercent: CGSize = .init(width: 100, height: 100)
        var sizeClipX = Clip(numerator: 1, denominator: 2)
        var sizeClipY = Clip(numerator: 1, denominator: 2)

        var displayName: String = ""

        var exactCenter: Bool = false

        var aroundSpace: CGFloat = 0

        var moveDistanceX: CGFloat = 0
        var moveDistanceY: CGFloat = 0

        var pairCurrentTo = OperationType.moveAndResizeToLeftHalf
    }

    struct Action: Identifiable, Codable, Equatable {
        var id: String
        var name: String
        var shortcutEnabled: Bool
        var shortcutSlot: Int?
        var operations: [Operation]

        init(id: String = "", name: String = "", actions: [Operation] = []) {
            self.id = id
            self.name = name
            self.shortcutEnabled = true
            self.operations = actions
        }

        init() {
            id = UUID().uuidString
            name = String(localized: "New Action", bundle: Storage.shared.localizedBundle)
            shortcutEnabled = true
            operations = []
        }
    }

    class ActionContext {
        var element: AXUIElement
        var screen: NSScreen?

        init(element: AXUIElement, screen: NSScreen? = nil) {
            self.element = element
            self.screen = screen
        }
    }

    static let shared = QuickAction()

    private init() {}

    private let operationToLayoutMap: [OperationType: LayoutManager.OperationType] = [
        .moveAndResizeToMaximize: .Maximize,
        .moveAndResizeToTopHalf: .TopHalf,
        .moveAndResizeToTopThird: .TopThird,
        .moveAndResizeToTopTwoThirds: .TopTwoThirds,
        .moveAndResizeToBottomHalf: .BottomHalf,
        .moveAndResizeToBottomThird: .BottomThird,
        .moveAndResizeToBottomTwoThirds: .BottomTwoThirds,
        .moveAndResizeToLeftHalf: .LeftHalf,
        .moveAndResizeToLeftThird: .LeftThird,
        .moveAndResizeToLeftTwoThirds: .LeftTwoThirds,
        .moveAndResizeToRightHalf: .RightHalf,
        .moveAndResizeToRightThird: .RightThird,
        .moveAndResizeToRightTwoThirds: .RightTwoThirds,
        .moveAndResizeToHorizontalCenterThird: .HorizontalCenterThird,
        .moveAndResizeToVerticalCenterThird: .VerticalCenterThird,
        .moveAndResizeToTopLeftQuarter: .TopLeftQuarter,
        .moveAndResizeToTopRightQuarter: .TopRightQuarter,
        .moveAndResizeToBottomLeftQuarter: .BottomLeftQuarter,
        .moveAndResizeToBottomRightQuarter: .BottomRightQuarter,
        .moveAndResizeToTopFourth: .TopFourth,
        .moveAndResizeToBottomFourth: .BottomFourth,
        .moveAndResizeToLeftFourth: .LeftFourth,
        .moveAndResizeToRightFourth: .RightFourth,
        .moveAndResizeToTopThreeFourths: .TopThreeFourths,
        .moveAndResizeToBottomThreeFourths: .BottomThreeFourths,
        .moveAndResizeToLeftThreeFourths: .LeftThreeFourths,
        .moveAndResizeToRightThreeFourths: .RightThreeFourths,
        .moveAndResizeToTopFifth: .TopFifth,
        .moveAndResizeToBottomFifth: .BottomFifth,
        .moveAndResizeToLeftFifth: .LeftFifth,
        .moveAndResizeToRightFifth: .RightFifth,
        .moveAndResizeToTopTwoFifths: .TopTwoFifths,
        .moveAndResizeToBottomTwoFifths: .BottomTwoFifths,
        .moveAndResizeToLeftTwoFifths: .LeftTwoFifths,
        .moveAndResizeToRightTwoFifths: .RightTwoFifths,
        .moveAndResizeToTopThreeFifths: .TopThreeFifths,
        .moveAndResizeToBottomThreeFifths: .BottomThreeFifths,
        .moveAndResizeToLeftThreeFifths: .LeftThreeFifths,
        .moveAndResizeToRightThreeFifths: .RightThreeFifths,
        .moveAndResizeToTopFourFifths: .TopFourFifths,
        .moveAndResizeToBottomFourFifths: .BottomFourFifths,
        .moveAndResizeToLeftFourFifths: .LeftFourFifths,
        .moveAndResizeToRightFourFifths: .RightFourFifths,
        .moveAndResizeToTopSixth: .TopSixth,
        .moveAndResizeToBottomSixth: .BottomSixth,
        .moveAndResizeToLeftSixth: .LeftSixth,
        .moveAndResizeToRightSixth: .RightSixth,
        .moveAndResizeToTopFiveSixths: .TopFiveSixths,
        .moveAndResizeToBottomFiveSixths: .BottomFiveSixths,
        .moveAndResizeToLeftFiveSixths: .LeftFiveSixths,
        .moveAndResizeToRightFiveSixths: .RightFiveSixths,
    ]

    public func invoke(action: Action, actionContext: ActionContext? = nil) {
        guard let element = actionContext?.element ?? AXUtils.getFocusedWindow() else { return }
        let context = ActionContext(element: element, screen: actionContext?.screen)
        invokeOperationsRecursively(operations: action.operations, context: context)
    }

    public func invoke(operations: [Operation], context: ActionContext) {
        invokeOperationsRecursively(operations: operations, context: context)
    }

    private func invokeOperationsRecursively(operations: [Operation], context: ActionContext) {
        if let first = operations.first {
            invokeOperation(operation: first, context: context)
            DispatchQueue.main.async {
                let rest = operations.filter({ first != $0 })
                self.invokeOperationsRecursively(operations: rest, context: context)
            }
        }
    }

    private func invokeOperation(operation: Operation, context: ActionContext) {
        switch operation.type {
        case .moveAndResizeToMaximize,
            .moveAndResizeToTopHalf,
            .moveAndResizeToBottomHalf,
            .moveAndResizeToLeftHalf,
            .moveAndResizeToRightHalf,
            .moveAndResizeToTopThird,
            .moveAndResizeToBottomThird,
            .moveAndResizeToLeftThird,
            .moveAndResizeToRightThird,
            .moveAndResizeToTopTwoThirds,
            .moveAndResizeToBottomTwoThirds,
            .moveAndResizeToLeftTwoThirds,
            .moveAndResizeToRightTwoThirds,
            .moveAndResizeToTopLeftQuarter,
            .moveAndResizeToTopRightQuarter,
            .moveAndResizeToBottomLeftQuarter,
            .moveAndResizeToBottomRightQuarter,
            .moveAndResizeToHorizontalCenterThird,
            .moveAndResizeToVerticalCenterThird,
            .moveAndResizeToTopFourth,
            .moveAndResizeToBottomFourth,
            .moveAndResizeToLeftFourth,
            .moveAndResizeToRightFourth,
            .moveAndResizeToTopThreeFourths,
            .moveAndResizeToBottomThreeFourths,
            .moveAndResizeToLeftThreeFourths,
            .moveAndResizeToRightThreeFourths,
            .moveAndResizeToTopFifth,
            .moveAndResizeToBottomFifth,
            .moveAndResizeToLeftFifth,
            .moveAndResizeToRightFifth,
            .moveAndResizeToTopTwoFifths,
            .moveAndResizeToBottomTwoFifths,
            .moveAndResizeToLeftTwoFifths,
            .moveAndResizeToRightTwoFifths,
            .moveAndResizeToTopThreeFifths,
            .moveAndResizeToBottomThreeFifths,
            .moveAndResizeToLeftThreeFifths,
            .moveAndResizeToRightThreeFifths,
            .moveAndResizeToTopFourFifths,
            .moveAndResizeToBottomFourFifths,
            .moveAndResizeToLeftFourFifths,
            .moveAndResizeToRightFourFifths,
            .moveAndResizeToTopSixth,
            .moveAndResizeToBottomSixth,
            .moveAndResizeToLeftSixth,
            .moveAndResizeToRightSixth,
            .moveAndResizeToTopFiveSixths,
            .moveAndResizeToBottomFiveSixths,
            .moveAndResizeToLeftFiveSixths,
            .moveAndResizeToRightFiveSixths,
            .moveAndResizeToFrame:
            invokeMoveAndResizeAction(operation: operation, context: context)

        case .moveToCenter,
            .moveToCorner,
            .moveToEdge,
            .moveToPosition,
            .moveByDistance:
            invokeMoveOperation(operation: operation, context: context)

        case .resizeToMaximize,
            .resizeToHorizontalMaximize,
            .resizeToVerticalMaximize,
            .resizeToVerticalHalf,
            .resizeToHorizontalHalf,
            .resizeToVerticalThird,
            .resizeToHorizontalThird,
            .resizeToVerticalTwoThirds,
            .resizeToHorizontalTwoThirds,
            .resizeToSize:
            invokeResizeOperation(operation: operation, context: context)

        case .displayToNextScreen,
            .displayToPreviousScreen,
            .displayToCustom:
            invokeDisplayOperation(operation: operation, context: context)

        case .pair:
            invokePairOperation(operation: operation, context: context)
        }
    }

    private func invokeMoveAndResizeAction(operation: Operation, context: ActionContext) {
        if operation.type == .moveAndResizeToMaximize {
            if let frame = getFrameForOperation(operation: operation, context: context) {
                LayoutManager.shared.setLayout(context.element, position: frame.origin, size: frame.size)
                return
            }
        }
        if operation.type == .moveAndResizeToFrame {
            var moveOperation = operation
            var resizeOperation = operation
            moveOperation.type = .moveToPosition
            resizeOperation.type = .resizeToSize
            if let position = getPositionForOperation(operation: moveOperation, context: context),
                let size = getSizeForOperation(operation: resizeOperation, context: context)
            {
                LayoutManager.shared.setLayout(context.element, position: position, size: size)
            }
            return
        }
        if let operation = operationToLayoutMap.first(where: { operation.type == $0.key }) {
            LayoutManager.shared.setLayoutFor(operation: operation.value, actionContext: context)
        }
    }

    private func invokeResizeOperation(operation: Operation, context: ActionContext) {
        if let size = getSizeForOperation(operation: operation, context: context) {
            LayoutManager.shared.setLayout(context.element, size: size)
        }
    }

    private func invokeMoveOperation(operation: Operation, context: ActionContext) {
        switch operation.type {
        case .moveToCorner:
            switch operation.cornerType {
            case .topLeft:
                LayoutManager.shared.setLayoutFor(operation: .MoveTopLeftCorner, actionContext: context)
            case .topRight:
                LayoutManager.shared.setLayoutFor(operation: .MoveTopRightCorner, actionContext: context)
            case .bottomLeft:
                LayoutManager.shared.setLayoutFor(operation: .MoveBottomLeftCorner, actionContext: context)
            case .bottomRight:
                LayoutManager.shared.setLayoutFor(operation: .MoveBottomRightCorner, actionContext: context)
            }
        case .moveToCenter:
            LayoutManager.shared.setLayoutFor(operation: operation.exactCenter ? .ExactCenter : .Center)
        case .moveToEdge:
            if let position = getPositionForOperation(operation: operation, context: context) {
                LayoutManager.shared.setLayout(context.element, position: position)
            }
        case .moveToPosition:
            if let element = AXUtils.getFocusedWindow(),
                let position = getPositionForOperation(operation: operation, context: context)
            {
                LayoutManager.shared.setLayout(element, position: position)
            }
        case .moveByDistance:
            let frame = AXUtils.getFrameFor(context.element)
            let origin = frame.origin + CGPoint(x: operation.moveDistanceX, y: operation.moveDistanceY)
            LayoutManager.shared.setLayout(context.element, position: origin)
        default:
            return
        }
    }

    private func invokeDisplayOperation(operation: Operation, context: ActionContext) {
        if operation.type == .displayToNextScreen {
            LayoutManager.shared.setLayoutFor(operation: .NextScreen, actionContext: context)
        }
        if operation.type == .displayToPreviousScreen {
            LayoutManager.shared.setLayoutFor(operation: .PreviousScreen, actionContext: context)
        }
        if operation.type == .displayToCustom {
            LayoutManager.shared.moveToScreen(context.element, name: operation.displayName, actionContext: context)
        }
    }

    private func invokePairOperation(operation: Operation, context: ActionContext) {
        if operation.type == .pair {
            let pairCurrentTo = operation.pairCurrentTo
            if let operation = operationToLayoutMap.first(where: { pairCurrentTo == $0.key }) {
                LayoutManager.shared.setLayoutFor(operation: operation.value, actionContext: context)
            }
            LayoutManager.shared.setLayoutFor(operation: .PairLast)
        }
    }

    private func getFrameForOperation(operation: Operation, context: ActionContext) -> NSRect? {
        guard let screen = context.screen ?? NSScreen.main else { return nil }
        if operation.type == .moveAndResizeToMaximize {
            let space = operation.aroundSpace
            let frame = AXUtils.getAXScreenVisibleFrame(screen)
            let origin = CGPoint(x: space, y: space) + frame.origin
            let size = CGSize(width: frame.width - space * 2, height: frame.height - space * 2)
            if size.width > 0 && size.height > 0 {
                return NSRect(origin: origin, size: size)
            }
        }
        return nil
    }

    private func getPositionForOperation(operation: Operation, context: ActionContext) -> CGPoint? {
        guard let screen = context.screen ?? NSScreen.main else { return nil }
        let type = operation.type
        let unitType = operation.positionUnitType
        let edgeType = operation.edgeType
        let position = operation.position
        let positionPercentage = operation.positionPercent
        let positionClipX = operation.positionClipX
        let positionClipY = operation.positionClipY
        let oldFrame = AXUtils.getFrameFor(context.element)
        let frame = AXUtils.getAXScreenVisibleFrame(screen)
        var result: CGPoint = .zero
        switch type {
        case .moveToPosition:
            switch unitType {
            case .px:
                result = CGPoint(x: position.width, y: position.height)
            case .clip:
                result = CGPoint(x: frame.width * positionClipX.value, y: frame.height * positionClipY.value)
            case .percent:
                result = CGPoint(
                    x: frame.width * positionPercentage.width / 100, y: frame.height * positionPercentage.height / 100)
            }
        case .moveToEdge:
            switch edgeType {
            case .top:
                result = CGPoint(x: oldFrame.origin.x - frame.origin.x, y: 0)
            case .bottom:
                result = CGPoint(x: oldFrame.origin.x - frame.origin.x, y: frame.height - oldFrame.size.height)
            case .left:
                result = CGPoint(x: 0, y: oldFrame.origin.y - frame.origin.y)
            case .right:
                result = CGPoint(x: frame.width - oldFrame.size.width, y: oldFrame.origin.y - frame.origin.y)
            }
        default:
            return nil
        }
        return result + frame.origin
    }

    private func getSizeForOperation(operation: Operation, context: ActionContext) -> CGSize? {
        guard let screen = context.screen ?? NSScreen.main else { return nil }
        let oldFrame = AXUtils.getFrameFor(context.element)
        let frame = AXUtils.getAXScreenVisibleFrame(screen)
        let type = operation.type
        let unitType = operation.sizeUnitType
        let size = operation.size
        let sizePercent = operation.sizePercent
        let sizeClipX = operation.sizeClipX
        let sizeClipY = operation.sizeClipY
        switch type {
        case .resizeToMaximize:
            return frame.size
        case .resizeToHorizontalMaximize:
            return CGSize(width: frame.width, height: oldFrame.height)
        case .resizeToVerticalMaximize:
            return CGSize(width: oldFrame.width, height: frame.height)
        case .resizeToHorizontalHalf:
            return CGSize(width: frame.width / 2, height: oldFrame.height)
        case .resizeToHorizontalThird:
            return CGSize(width: frame.width / 3, height: oldFrame.height)
        case .resizeToHorizontalTwoThirds:
            return CGSize(width: frame.width / 3 * 2, height: oldFrame.height)
        case .resizeToVerticalHalf:
            return CGSize(width: oldFrame.width, height: frame.height / 2)
        case .resizeToVerticalThird:
            return CGSize(width: oldFrame.width, height: frame.height / 3)
        case .resizeToVerticalTwoThirds:
            return CGSize(width: oldFrame.width, height: frame.height / 3 * 2)
        case .resizeToSize:
            switch unitType {
            case .px:
                return size
            case .clip:
                return CGSize(width: frame.width * sizeClipX.value, height: frame.height * sizeClipY.value)
            case .percent:
                return frame.size * sizePercent / 100
            }
        default:
            return nil
        }
    }
}
