//
//  LayoutManager.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/10.
//
import Foundation
import SwiftUI

class LayoutManager {
    enum OperationType: Codable {
        case Up
        case Down
        case Left
        case Right

        case Maximize
        case TopHalf
        case TopThird
        case TopTwoThirds
        case BottomHalf
        case BottomThird
        case BottomTwoThirds
        case LeftHalf
        case LeftThird
        case LeftTwoThirds
        case RightHalf
        case RightThird
        case RightTwoThirds
        case HorizontalCenterThird
        case VerticalCenterThird
        case TopLeftQuarter
        case TopRightQuarter
        case BottomLeftQuarter
        case BottomRightQuarter
        case TopFourth
        case BottomFourth
        case LeftFourth
        case RightFourth
        case TopThreeFourths
        case BottomThreeFourths
        case LeftThreeFourths
        case RightThreeFourths
        case TopFifth
        case BottomFifth
        case LeftFifth
        case RightFifth
        case TopTwoFifths
        case BottomTwoFifths
        case LeftTwoFifths
        case RightTwoFifths
        case TopThreeFifths
        case BottomThreeFifths
        case LeftThreeFifths
        case RightThreeFifths
        case TopFourFifths
        case BottomFourFifths
        case LeftFourFifths
        case RightFourFifths
        case TopSixth
        case BottomSixth
        case LeftSixth
        case RightSixth
        case TopFiveSixths
        case BottomFiveSixths
        case LeftFiveSixths
        case RightFiveSixths

        case MoveUpward
        case MoveDownward
        case MoveLeftward
        case MoveRightward
        case MoveUpwardLittle
        case MoveDownwardLittle
        case MoveLeftwardLittle
        case MoveRightwardLittle
        case MoveTopLeftCorner
        case MoveTopRightCorner
        case MoveBottomLeftCorner
        case MoveBottomRightCorner

        case Center
        case ExactCenter

        case Pair
        case PairFor3
        case PairLast

        case NextScreen
        case PreviousScreen

        case NextSpace
        case PreviousSpace

        case Restore
    }

    private let fixedClipValues: [(operation: OperationType, position: CGPoint, size: CGSize)] = [
        (operation: .Maximize, position: .zero, size: .init(width: 1, height: 1)),
        (operation: .TopHalf, position: .zero, size: .init(width: 1, height: 1.0 / 2)),
        (operation: .TopThird, position: .zero, size: .init(width: 1, height: 1.0 / 3)),
        (operation: .TopTwoThirds, position: .zero, size: .init(width: 1, height: 2.0 / 3)),
        (operation: .BottomHalf, position: .init(x: 0, y: 1.0 / 2), size: .init(width: 1, height: 1.0 / 2)),
        (operation: .BottomThird, position: .init(x: 0, y: 2.0 / 3), size: .init(width: 1, height: 1.0 / 3)),
        (operation: .BottomTwoThirds, position: .init(x: 0, y: 1.0 / 3), size: .init(width: 1, height: 2.0 / 3)),
        (operation: .LeftHalf, position: .zero, size: .init(width: 1.0 / 2, height: 1)),
        (operation: .LeftThird, position: .zero, size: .init(width: 1.0 / 3, height: 1)),
        (operation: .LeftTwoThirds, position: .zero, size: .init(width: 2.0 / 3, height: 1)),
        (operation: .RightHalf, position: .init(x: 1.0 / 2, y: 0), size: .init(width: 1.0 / 2, height: 1)),
        (operation: .RightThird, position: .init(x: 2.0 / 3, y: 0), size: .init(width: 1.0 / 3, height: 1)),
        (operation: .RightTwoThirds, position: .init(x: 1.0 / 3, y: 0), size: .init(width: 2.0 / 3, height: 1)),
        (operation: .HorizontalCenterThird, position: .init(x: 0, y: 1.0 / 3), size: .init(width: 1, height: 1.0 / 3)),
        (operation: .VerticalCenterThird, position: .init(x: 1.0 / 3, y: 0), size: .init(width: 1.0 / 3, height: 1)),
        (operation: .TopLeftQuarter, position: .init(x: 0, y: 0), size: .init(width: 1.0 / 2, height: 1.0 / 2)),
        (operation: .TopRightQuarter, position: .init(x: 1.0 / 2, y: 0), size: .init(width: 1.0 / 2, height: 1.0 / 2)),
        (
            operation: .BottomLeftQuarter, position: .init(x: 0, y: 1.0 / 2),
            size: .init(width: 1.0 / 2, height: 1.0 / 2)
        ),
        (
            operation: .BottomRightQuarter, position: .init(x: 1.0 / 2, y: 1.0 / 2),
            size: .init(width: 1.0 / 2, height: 1.0 / 2)
        ),
        (operation: .TopFourth, position: .init(x: 0, y: 0), size: .init(width: 1, height: 1.0 / 4)),
        (operation: .BottomFourth, position: .init(x: 0, y: 3.0 / 4), size: .init(width: 1, height: 1.0 / 4)),
        (operation: .LeftFourth, position: .init(x: 0, y: 0), size: .init(width: 1.0 / 4, height: 1)),
        (operation: .RightFourth, position: .init(x: 3.0 / 4, y: 0), size: .init(width: 1.0 / 4, height: 1)),
        (operation: .TopThreeFourths, position: .init(x: 0, y: 0), size: .init(width: 1, height: 3.0 / 4)),
        (operation: .BottomThreeFourths, position: .init(x: 0, y: 1.0 / 4), size: .init(width: 1, height: 3.0 / 4)),
        (operation: .LeftThreeFourths, position: .init(x: 0, y: 0), size: .init(width: 3.0 / 4, height: 1)),
        (operation: .RightThreeFourths, position: .init(x: 1.0 / 4, y: 0), size: .init(width: 3.0 / 4, height: 1)),
        (operation: .TopFifth, position: .init(x: 0, y: 0), size: .init(width: 1, height: 1.0 / 5)),
        (operation: .BottomFifth, position: .init(x: 0, y: 4.0 / 5), size: .init(width: 1, height: 1.0 / 5)),
        (operation: .LeftFifth, position: .init(x: 0, y: 0), size: .init(width: 1.0 / 5, height: 1)),
        (operation: .RightFifth, position: .init(x: 4.0 / 5, y: 0), size: .init(width: 1.0 / 5, height: 1)),
        (operation: .TopTwoFifths, position: .init(x: 0, y: 0), size: .init(width: 1, height: 2.0 / 5)),
        (operation: .BottomTwoFifths, position: .init(x: 0, y: 3.0 / 5), size: .init(width: 1, height: 2.0 / 5)),
        (operation: .LeftTwoFifths, position: .init(x: 0, y: 0), size: .init(width: 2.0 / 5, height: 1)),
        (operation: .RightTwoFifths, position: .init(x: 3.0 / 5, y: 0), size: .init(width: 2.0 / 5, height: 1)),
        (operation: .TopThreeFifths, position: .init(x: 0, y: 0), size: .init(width: 1, height: 3.0 / 5)),
        (operation: .BottomThreeFifths, position: .init(x: 0, y: 2.0 / 5), size: .init(width: 1, height: 3.0 / 5)),
        (operation: .LeftThreeFifths, position: .init(x: 0, y: 0), size: .init(width: 3.0 / 5, height: 1)),
        (operation: .RightThreeFifths, position: .init(x: 2.0 / 5, y: 0), size: .init(width: 3.0 / 5, height: 1)),
        (operation: .TopFourFifths, position: .init(x: 0, y: 0), size: .init(width: 1, height: 4.0 / 5)),
        (operation: .BottomFourFifths, position: .init(x: 0, y: 1.0 / 5), size: .init(width: 1, height: 4.0 / 5)),
        (operation: .LeftFourFifths, position: .init(x: 0, y: 0), size: .init(width: 4.0 / 5, height: 1)),
        (operation: .RightFourFifths, position: .init(x: 1.0 / 5, y: 0), size: .init(width: 4.0 / 5, height: 1)),
        (operation: .TopSixth, position: .init(x: 0, y: 0), size: .init(width: 1, height: 1.0 / 6)),
        (operation: .BottomSixth, position: .init(x: 0, y: 5.0 / 6), size: .init(width: 1, height: 1.0 / 6)),
        (operation: .LeftSixth, position: .init(x: 0, y: 0), size: .init(width: 1.0 / 6, height: 1)),
        (operation: .RightSixth, position: .init(x: 5.0 / 6, y: 0), size: .init(width: 1.0 / 6, height: 1)),
        (operation: .TopFiveSixths, position: .init(x: 0, y: 0), size: .init(width: 1, height: 5.0 / 6)),
        (operation: .BottomFiveSixths, position: .init(x: 0, y: 1.0 / 6), size: .init(width: 1, height: 5.0 / 6)),
        (operation: .LeftFiveSixths, position: .init(x: 0, y: 0), size: .init(width: 5.0 / 6, height: 1)),
        (operation: .RightFiveSixths, position: .init(x: 1.0 / 6, y: 0), size: .init(width: 5.0 / 6, height: 1)),
    ]

    public static let shared = LayoutManager()

    var layoutListener = LayoutListener.shared

    @AppStorage(Constants.clipHorizontalKey) var horizontalClips = Constants.clipHorizontalDefaults
    @AppStorage(Constants.clipVerticalKey) var verticalClips = Constants.clipVerticalDefaults
    @AppStorage(Constants.clipExcludeKey) var excludes = Constants.clipExcludeDefaults
    @AppStorage(Constants.clipScreenClipsKey) var screenClips = Constants.clipScreenClipsDefaults

    private init() {}

    public func setLayoutFor(operation: OperationType, actionContext: QuickAction.ActionContext? = nil) {
        if !shouldLayout() { return }

        guard let element = actionContext?.element ?? AXUtils.getFocusedWindow() else { return }
        let windowId = WindowUtil.getWindowId(element)

        preLayout(element, windowId: windowId)

        switch operation {
        case .Maximize,
            .Up, .Down, .Left, .Right,
            .TopHalf, .TopThird, .TopTwoThirds,
            .BottomHalf, .BottomThird, .BottomTwoThirds,
            .LeftHalf, .LeftThird, .LeftTwoThirds,
            .RightHalf, .RightThird, .RightTwoThirds,
            .HorizontalCenterThird,
            .VerticalCenterThird,
            .TopLeftQuarter, .TopRightQuarter, .BottomLeftQuarter, .BottomRightQuarter,
            .TopFourth,
            .BottomFourth,
            .LeftFourth,
            .RightFourth,
            .TopThreeFourths,
            .BottomThreeFourths,
            .LeftThreeFourths,
            .RightThreeFourths,
            .TopFifth,
            .BottomFifth,
            .LeftFifth,
            .RightFifth,
            .TopTwoFifths,
            .BottomTwoFifths,
            .LeftTwoFifths,
            .RightTwoFifths,
            .TopThreeFifths,
            .BottomThreeFifths,
            .LeftThreeFifths,
            .RightThreeFifths,
            .TopFourFifths,
            .BottomFourFifths,
            .LeftFourFifths,
            .RightFourFifths,
            .TopSixth,
            .BottomSixth,
            .LeftSixth,
            .RightSixth,
            .TopFiveSixths,
            .BottomFiveSixths,
            .LeftFiveSixths,
            .RightFiveSixths:
            clipWindow(element, operation: operation, actionContext: actionContext)

        case .MoveUpward, .MoveDownward, .MoveLeftward, .MoveRightward:
            moveWindow(element, operation: operation, actionContext: actionContext)
        case .MoveUpwardLittle, .MoveDownwardLittle, .MoveLeftwardLittle, .MoveRightwardLittle:
            moveWindow(element, operation: castMovementOperation(operation), distance: 50, actionContext: actionContext)

        case .MoveTopLeftCorner, .MoveTopRightCorner, .MoveBottomLeftCorner, .MoveBottomRightCorner:
            moveWindowToCorner(element, operation: operation, actionContext: actionContext)
        case .Center:
            moveWindowToCenter(element, actionContext: actionContext)
        case .ExactCenter:
            moveWindowToCenter(element, exact: true, actionContext: actionContext)
        case .Pair:
            pairWindow(element)
        case .PairFor3:
            pairWindowFor3(element)
        case .PairLast:
            pairLastWindow(element, actionContext: actionContext)
        case .NextScreen, .PreviousScreen:
            moveToScreen(element, operation: operation, actionContext: actionContext)
        case .NextSpace, .PreviousSpace:
            moveToSpace(element, operation: operation, actionContext: actionContext)
        case .Restore:
            restore(element)
        }

        postLayout(element, windowId: windowId)
    }

    public func setLayout(_ element: AXUIElement, position: CGPoint? = nil, size: CGSize? = nil) {
        if !shouldLayout() { return }

        guard let element = AXUtils.getFocusedWindow() else { return }
        let windowId = WindowUtil.getWindowId(element)

        preLayout(element, windowId: windowId)

        if let position {
            AXUtils.setPositionFor(element, position: position)
        }
        if let size {
            AXUtils.setSizeFor(element, size: size)
        }

        postLayout(element, windowId: windowId)
    }

    private func shouldLayout() -> Bool {
        guard let identifier = Utils.getFrontmostApplicationIdentifier() else {
            return false
        }
        if excludes.contains(identifier) {
            return false
        }
        if !Utils.checkAccessibility() { return false }

        return true
    }

    private func preLayout(_ element: AXUIElement, windowId: CGWindowID?) {
        layoutListener.checkFrame(element, windowId: windowId)
    }

    private func postLayout(_ element: AXUIElement, windowId: CGWindowID?) {
        layoutListener.refreshLayoutRecord(element, windowId: windowId)
    }

    private func clipWindow(
        _ element: AXUIElement, operation: OperationType, actionContext: QuickAction.ActionContext? = nil
    ) {
        guard let screen = actionContext?.screen ?? NSScreen.main else { return }
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        let currentLayout = AXUtils.getFrameFor(element)

        let layout = getClipLayout(operation, element: element, screen: screen)
        var newPosition = layout.origin
        let newSize = layout.size

        let sizeFirst = operation == .Down && currentLayout.height > layout.height
        AXUtils.setFrameFor(element, frame: layout, sizeFirst: sizeFirst)

        let resized = AXUtils.getSizeFor(element)
        let isWidthMatch = Utils.isRoughlyEqual(resized.width, newSize.width)
        let isHeightMatch = Utils.isRoughlyEqual(resized.height, newSize.height)

        let minSizeOperations: [OperationType] = [.Up, .Down, .Left, .Right]
        if minSizeOperations.firstIndex(of: operation) != nil {
            if !isWidthMatch {
                layoutListener.setMinSize(resized.width, nil)
            }
            if !isHeightMatch {
                layoutListener.setMinSize(nil, resized.height)
            }
        }

        var shouldAdjustPosition = false
        if operation == .Down && !isHeightMatch {
            shouldAdjustPosition.toggle()
            newPosition.y = screenFrame.origin.y + screenFrame.height - resized.height
        }
        if operation == .Right && !isWidthMatch {
            shouldAdjustPosition.toggle()
            newPosition.x = screenFrame.origin.x + screenFrame.width - resized.width
        }
        if shouldAdjustPosition {
            #if DEBUG
                print(
                    "frame changed! target: (\(newSize.width), \(newSize.height)), resized: (\(resized.width), \(resized.height))"
                )
            #endif
            AXUtils.setPositionFor(element, position: newPosition)
        }
    }

    private func moveWindow(
        _ window: AXUIElement, operation: OperationType, distance: CGFloat? = nil,
        actionContext: QuickAction.ActionContext? = nil
    ) {
        guard let screen = actionContext?.screen ?? NSScreen.main else { return }
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        let windowSize = AXUtils.getSizeFor(window)
        let windowPosition = AXUtils.getPositionFor(window)
        let safeInset: CGFloat = 30
        var size: CGFloat = 0
        var position: CGFloat = 0
        var minD: CGFloat = 0
        var maxD: CGFloat = 0
        if operation == .MoveLeftward || operation == .MoveRightward {
            size = windowSize.width
            position = windowPosition.x
            minD = screenFrame.origin.x
            maxD = screenFrame.origin.x + screenFrame.width
        }
        if operation == .MoveUpward || operation == .MoveDownward {
            size = windowSize.height
            position = windowPosition.y
            minD = screenFrame.origin.y
            maxD = screenFrame.origin.y + screenFrame.height
        }
        if let distance {
            size = distance
        }
        var target = windowPosition
        if operation == .MoveUpward {
            var newPos = position - size
            if Utils.isRoughlyEqual(maxD - safeInset, position) {
                newPos += safeInset
            }
            if Utils.isRoughlyEqual(newPos, minD) {
                newPos = minD
            }
            target.y = max(newPos, minD)
        } else if operation == .MoveDownward {
            var newPos = position + size
            let attachPosition = maxD - windowSize.height
            if Utils.isRoughlyEqual(newPos + windowSize.height, maxD) {
                newPos = attachPosition
            }
            if position - attachPosition < -Constants.deviation && newPos - attachPosition > Constants.deviation {
                newPos = attachPosition
            }

            target.y = min(maxD - safeInset, newPos)
        } else if operation == .MoveLeftward {
            var newPos = position - size
            if Utils.isRoughlyEqual(maxD - safeInset, position) {
                newPos += safeInset
            }
            if Utils.isRoughlyEqual(newPos, minD) {
                newPos = minD
            }
            if position - minD > Constants.deviation && newPos - minD < -Constants.deviation {
                newPos = minD
            }

            target.x = max(newPos, safeInset + minD - windowSize.width)
        } else if operation == .MoveRightward {
            var newPos = position + size
            if Utils.isRoughlyEqual(position + windowSize.width, minD + safeInset) {
                newPos -= safeInset
            }
            let attachPosition = maxD - windowSize.width
            if Utils.isRoughlyEqual(newPos + windowSize.width, maxD) {
                newPos = attachPosition
            }
            if position - attachPosition < -Constants.deviation && newPos - attachPosition > Constants.deviation {
                newPos = attachPosition
            }
            target.x = min(maxD - safeInset, newPos)
        }
        AXUtils.setPositionFor(window, position: target)
    }

    private func moveWindowToCorner(
        _ element: AXUIElement, operation: OperationType, actionContext: QuickAction.ActionContext? = nil
    ) {
        guard let screen = actionContext?.screen ?? NSScreen.main else { return }
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        let windowSize = AXUtils.getSizeFor(element)
        var position: CGPoint = screenFrame.origin
        switch operation {
        case .MoveTopRightCorner:
            position.x = screenFrame.origin.x + screenFrame.width - windowSize.width
        case .MoveBottomLeftCorner:
            position.y = screenFrame.origin.y + screenFrame.height - windowSize.height
        case .MoveBottomRightCorner:
            position.x = screenFrame.origin.x + screenFrame.width - windowSize.width
            position.y = screenFrame.origin.y + screenFrame.height - windowSize.height
        default:
            position.x = screenFrame.origin.x
        }
        AXUtils.setPositionFor(element, position: position)
    }

    private func moveWindowToCenter(
        _ element: AXUIElement, exact: Bool = false, actionContext: QuickAction.ActionContext? = nil
    ) {
        guard let screen = actionContext?.screen ?? NSScreen.main else { return }
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        let windowSize = AXUtils.getSizeFor(element)
        var newPosition = CGPoint(
            x: screenFrame.origin.x + screenFrame.width / 2 - windowSize.width / 2,
            y: screenFrame.origin.y + (screenFrame.height - windowSize.height) / 4
        )
        if exact {
            newPosition.y = screenFrame.origin.y + (screenFrame.height - windowSize.height) / 2
        }
        AXUtils.setPositionFor(element, position: newPosition)
    }

    private func pairWindow(_ element: AXUIElement) {
        guard let screen = layoutListener.lastScreen else { return }
        guard let last1Layout = layoutListener.last1Layout else { return }
        guard let layout = getPairWindowLayout(lastLayout: last1Layout, screen: screen) else { return }

        AXUtils.setFrameFor(element, frame: layout)

        layoutListener.bindPair()
        NotificationCenter.default.post(name: .pairWindow, object: nil)

        if screen != NSScreen.main {
            self.ensureFrame(element, frame: layout)
        }
    }

    func pairWindow(_ element: AXUIElement, for forElement: AXUIElement) {
        guard let screen = NSScreen.main else { return }
        let last1Layout = AXUtils.getFrameFor(element)

        if let layout = getPairWindowLayout(lastLayout: last1Layout, screen: screen) {
            AXUtils.setFrameFor(forElement, frame: layout)
        } else {
            layoutListener.breakPair()
        }
    }

    func pairLastWindow(_ element: AXUIElement, actionContext: QuickAction.ActionContext? = nil) {
        guard
            let screen = actionContext?.screen ?? NSScreen.main,
            let lastWindowId = layoutListener.lastWindowId,
            let lastElement = layoutListener.windowIdToElement[lastWindowId],
            let layout = getPairWindowLayout(lastLayout: AXUtils.getFrameFor(element), screen: screen)
        else { return }

        AXUtils.setPositionFor(lastElement, position: layout.origin)
        AXUtils.setSizeFor(lastElement, size: layout.size)

        layoutListener.bindPair()
    }

    func restore(_ element: AXUIElement) {
        if let originalFrame = layoutListener.getOriginalFrame(element) {
            AXUtils.setFrameFor(element, frame: originalFrame)

            let frame = AXUtils.getFrameFor(element)
            if frame != originalFrame {
                DispatchQueue.main.async {
                    AXUtils.setFrameFor(element, frame: originalFrame)
                }
            }
        }
    }

    func getPairWindowLayout(lastLayout: NSRect, screen: NSScreen) -> NSRect? {
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)

        let layoutMinX = lastLayout.origin.x
        let layoutMaxX = lastLayout.origin.x + lastLayout.width
        let layoutMinY = lastLayout.origin.y
        let layoutMaxY = lastLayout.origin.y + lastLayout.height
        let screenMinX = screenFrame.origin.x
        let screenMaxX = screenFrame.origin.x + screenFrame.width
        let screenMinY = screenFrame.origin.y
        let screenMaxY = screenFrame.origin.y + screenFrame.height
        let isRoughlyEqualOnTop =
            Utils.isRoughlyEqual(layoutMinY, screenMinY, error: Constants.minSizeForWindow) || layoutMinY < screenMinY
        let isRoughlyEqualOnBottom =
            Utils.isRoughlyEqual(layoutMaxY, screenMaxY, error: Constants.minSizeForWindow) || layoutMaxY > screenMaxY
        let isRoughlyEqualOnLeft =
            Utils.isRoughlyEqual(layoutMinX, screenMinX, error: Constants.minSizeForWindow) || layoutMinX < screenMinX
        let isRoughlyEqualOnRight =
            Utils.isRoughlyEqual(layoutMaxX, screenMaxX, error: Constants.minSizeForWindow) || layoutMaxX > screenMaxX

        let equals = [isRoughlyEqualOnTop, isRoughlyEqualOnBottom, isRoughlyEqualOnLeft, isRoughlyEqualOnRight]
        let equalCount = equals.filter({ v in v == true }).count

        if equalCount == 4 {
            return nil
        }

        if equalCount == 3 {
            let pairLayouts: [(direction: OperationType, occupied: CGFloat, remain: CGFloat)] = [
                (direction: .Up, occupied: screenMaxY - layoutMinY, remain: layoutMinY - screenMinY),
                (direction: .Down, occupied: layoutMaxY - screenMinY, remain: screenMaxY - layoutMaxY),
                (direction: .Left, occupied: screenMaxX - layoutMinX, remain: layoutMinX - screenMinX),
                (direction: .Right, occupied: layoutMaxX - screenMinX, remain: screenMaxX - layoutMaxX),
            ]
            if let index = equals.firstIndex(of: false) {
                let paired = pairLayouts[index]
                if paired.remain < Constants.minSizeForWindow {
                    return nil
                }
                var layoutResult = screenFrame
                let occupied = paired.occupied

                switch paired.direction {
                case .Up:
                    layoutResult.size.height -= occupied
                case .Down:
                    layoutResult.size.height -= occupied
                    layoutResult.origin.y += occupied
                case .Left:
                    layoutResult.size.width -= occupied
                case .Right:
                    layoutResult.size.width -= occupied
                    layoutResult.origin.x += occupied
                default:
                    return nil
                }
                return layoutResult
            }
        }

        if equalCount == 2 && Storage.shared.smartPairMode {
            var origin: NSPoint? = nil
            var size: NSSize? = nil
            let isNormalScreen = screen.frame.width > screen.frame.height
            let sizing = Storage.shared.smartPairModeSizing
            if isNormalScreen {
                if equals == [true, false, true, false] {
                    origin = .init(x: layoutMaxX, y: screenMinY)
                    size = .init(
                        width: screenMaxX - layoutMaxX,
                        height: (sizing == .maximize ? screenMaxY : layoutMaxY) - screenMinY)
                }
                if equals == [true, false, false, true] {
                    origin = .init(x: screenMinX, y: screenMinY)
                    size = .init(
                        width: layoutMinX - screenMinX,
                        height: (sizing == .maximize ? screenMaxY : layoutMaxY) - screenMinY)
                }
                if equals == [false, true, true, false] {
                    origin = .init(x: layoutMaxX, y: sizing == .maximize ? screenMinY : layoutMinY)
                    size = .init(
                        width: screenMaxX - layoutMaxX,
                        height: screenMaxY - (sizing == .maximize ? screenMinY : layoutMinY))
                }
                if equals == [false, true, false, true] {
                    origin = .init(x: screenMinX, y: sizing == .maximize ? screenMinY : layoutMinY)
                    size = .init(
                        width: layoutMinX - screenMinX,
                        height: screenMaxY - (sizing == .maximize ? screenMinY : layoutMinY))
                }
            } else {
                if equals == [true, false, true, false] {
                    origin = .init(x: screenMinX, y: layoutMaxY)
                    size = .init(
                        width: (sizing == .maximize ? screenMaxX : layoutMaxX) - screenMinX,
                        height: screenMaxY - layoutMaxY)
                }
                if equals == [true, false, false, true] {
                    origin = .init(x: sizing == .maximize ? screenMinX : layoutMinX, y: layoutMaxY)
                    size = .init(
                        width: screenMaxX - (sizing == .maximize ? screenMinX : layoutMinX),
                        height: screenMaxY - layoutMaxY)
                }
                if equals == [false, true, true, false] {
                    origin = .init(x: screenMinX, y: screenMinY)
                    size = .init(
                        width: (sizing == .maximize ? screenMaxX : layoutMaxX) - screenMinX,
                        height: layoutMinY - screenMinY)
                }
                if equals == [false, true, false, true] {
                    origin = .init(x: sizing == .maximize ? screenMinX : layoutMinX, y: screenMinY)
                    size = .init(
                        width: screenMaxX - (sizing == .maximize ? screenMinX : layoutMinX),
                        height: layoutMinY - screenMinY)
                }
            }

            if let origin, let size {
                return .init(origin: origin, size: size)
            }
        }
        return nil
    }

    private func pairWindowFor3(_ element: AXUIElement) {
        guard let screen = NSScreen.main else { return }
        guard let last2layout = layoutListener.last2layout else { return }
        guard let last1Layout = layoutListener.last1Layout else { return }
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        var clipped = Utils.clipSpaceFor(last1Layout, spaces: [screenFrame])
        clipped = Utils.clipSpaceFor(last2layout, spaces: clipped)
        clipped = Utils.mergeSpaces(clipped)
        if clipped.count == 1 {
            let layout = clipped[0]
            AXUtils.setPositionFor(element, position: layout.origin)
            AXUtils.setSizeFor(element, size: layout.size)
        }
    }

    private func moveToScreen(
        _ element: AXUIElement, operation: OperationType, actionContext: QuickAction.ActionContext? = nil
    ) {
        let screens = NSScreen.screens
        guard
            let mainScreen = actionContext?.screen ?? NSScreen.main,
            let currentIndex = screens.firstIndex(of: mainScreen),
            screens.count > 1
        else { return }
        var nextIndex = currentIndex
        switch operation {
        case .NextScreen:
            nextIndex = currentIndex + 1
        case .PreviousScreen:
            nextIndex = currentIndex - 1
        default:
            nextIndex = currentIndex
        }
        let nextScreen = screens[(nextIndex + screens.count) % screens.count]
        moveToScreen(screen: nextScreen, actionContext: actionContext)
        actionContext?.screen = nextScreen
    }

    public func moveToScreen(_ element: AXUIElement, name: String, actionContext: QuickAction.ActionContext? = nil) {
        if let screen = NSScreen.screens.first(where: { name == $0.localizedName }) {
            moveToScreen(screen: screen, actionContext: actionContext)
            actionContext?.screen = screen
        }
    }

    private func moveToScreen(screen: NSScreen, actionContext: QuickAction.ActionContext? = nil) {
        guard
            let window = AXUtils.getFocusedWindow(),
            let mainScreen = actionContext?.screen ?? NSScreen.main
        else { return }
        let mainVisibleFrame = AXUtils.getAXScreenVisibleFrame(mainScreen)
        let nextVisibleFrame = AXUtils.getAXScreenVisibleFrame(screen)
        let oldSize = AXUtils.getSizeFor(window)
        let oldPosition = AXUtils.getPositionFor(window)

        let layout = NSRect(
            origin: (oldPosition - mainVisibleFrame.origin) / mainVisibleFrame.size * nextVisibleFrame.size
                + nextVisibleFrame.origin,
            size: oldSize / mainVisibleFrame.size * nextVisibleFrame.size
        )
        AXUtils.setFrameFor(window, frame: layout)

        if actionContext == nil {
            self.ensureFrame(window, frame: layout)
        }
    }

    private func moveToSpace(
        _ element: AXUIElement, operation: OperationType, actionContext: QuickAction.ActionContext? = nil
    ) {
        if operation == .PreviousSpace {
            SpaceManager.shared.moveToSpace(element, direction: .prev)
        }
        if operation == .NextSpace {
            SpaceManager.shared.moveToSpace(element, direction: .next)
        }
    }

    private func getClipLayout(_ operation: OperationType, element: AXUIElement, screen: NSScreen) -> NSRect {
        let visibleFrame = screen.visibleFrame
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)

        if let fixed = fixedClipValues.first(where: { operation == $0.operation }) {
            return .init(
                origin: screenFrame.origin + fixed.position * screenFrame.size, size: screenFrame.size * fixed.size)
        }

        var windowSize = AXUtils.getSizeFor(element, initial: screenFrame.size)
        var windowPosition = AXUtils.getPositionFor(element, initial: screenFrame.origin)

        let screenClip = screenClips.first(where: { $0.name == screen.localizedName })

        let isHorizontal = [.Left, .Right].contains(operation)
        let isVertical = [.Up, .Down].contains(operation)
        if isHorizontal {
            windowSize.width = getSizeFor(
                operation,
                current: windowSize.width,
                clips: getClips(visibleFrame.width, clips: screenClip?.horizontal ?? horizontalClips),
                origin: windowPosition.x,
                screen: screen
            )
            windowPosition.x = getPositionFor(operation, size: windowSize.width, screen: screen)
        }
        if isVertical {
            windowSize.height = getSizeFor(
                operation,
                current: windowSize.height,
                clips: getClips(visibleFrame.height, clips: screenClip?.vertical ?? verticalClips),
                origin: windowPosition.y,
                screen: screen
            )
            windowPosition.y = getPositionFor(operation, size: windowSize.height, screen: screen)
        }

        return CGRect(x: windowPosition.x, y: windowPosition.y, width: windowSize.width, height: windowSize.height)
    }

    private func getSizeFor(
        _ operation: OperationType, current: CGFloat, clips: [CGFloat], origin: CGFloat, screen: NSScreen
    ) -> CGFloat {
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)

        let first = clips[0]
        let maxX = screenFrame.origin.x + screenFrame.size.width
        let maxY = screenFrame.origin.y + screenFrame.size.height
        let isHorizontal = operation == .Left || operation == .Right
        let isVertical = operation == .Up || operation == .Down

        let shouldReturnFirst =
            (operation == .Up && origin > screenFrame.origin.y + Constants.deviation)
            || (operation == .Down && !Utils.isRoughlyEqual(origin + current, maxY))
            || (operation == .Left && origin > screenFrame.origin.x + Constants.deviation)
            || (operation == .Right && !Utils.isRoughlyEqual(origin + current, maxX))
        if shouldReturnFirst {
            return first
        }
        if let minSize = layoutListener.minSizeForCurrentWindow {
            if isHorizontal && Utils.isRoughlyEqual(current, minSize.width) {
                return first
            }
            if isVertical && Utils.isRoughlyEqual(current, minSize.height) {
                return first
            }
        }
        for index in clips.indices {
            let clip = clips[index]
            if Utils.isRoughlyEqual(current, clip) {
                var result = clips[(index + 1) % clips.count]
                if let minSize = layoutListener.minSizeForCurrentWindow {
                    if isHorizontal {
                        result = max(result, minSize.width)
                    }
                    if isVertical {
                        result = max(result, minSize.height)
                    }
                }
                return result
            }
            if current > clip {
                if let minSize = layoutListener.minSizeForCurrentWindow {
                    if isHorizontal && minSize.width > clip {
                        return max(minSize.width, first)
                    }
                    if isVertical && minSize.height > clip {
                        return max(minSize.height, first)
                    }
                }
                return clips[index]
            }
        }
        return first
    }

    private func getPositionFor(_ operation: OperationType, size: CGFloat, screen: NSScreen) -> CGFloat {
        let screenFrame = AXUtils.getAXScreenVisibleFrame(screen)
        if operation == .Up {
            return screenFrame.origin.y
        }
        if operation == .Down {
            return screenFrame.origin.y + screenFrame.height - size
        }
        if operation == .Left {
            return screenFrame.origin.x
        }
        if operation == .Right {
            return screenFrame.origin.x + screenFrame.width - size
        }

        return 0
    }

    private func getClips(_ size: CGFloat, clips: [Clip]) -> [CGFloat] {
        return clips.map({ clip in
            return size * clip.value
        })
    }

    private func castMovementOperation(_ operation: OperationType) -> OperationType {
        if operation == .MoveLeftwardLittle {
            return .MoveLeftward
        }
        if operation == .MoveRightwardLittle {
            return .MoveRightward
        }
        if operation == .MoveUpwardLittle {
            return .MoveUpward
        }
        if operation == .MoveDownwardLittle {
            return .MoveDownward
        }
        return .MoveUpward
    }

    private func ensureFrame(_ element: AXUIElement, frame: NSRect) {
        DispatchQueue.main.async {
            let resized = AXUtils.getFrameFor(element)
            if !Utils.isRoughlyEqual(resized.width, frame.height) || !Utils.isRoughlyEqual(resized.height, frame.height)
            {
                AXUtils.setFrameFor(element, frame: frame)
            }
        }
    }
}
