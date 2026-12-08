import Combine
import KeyboardShortcuts
//
//  QuickActionListOperator.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/19.
//
import SwiftUI

extension NSTextField {
    fileprivate var nonMarkedStringValue: String {
        guard let textView = currentEditor() as? NSTextView else {
            return stringValue
        }
        let fullText = stringValue
        let markedRange = textView.markedRange()
        if markedRange.length == 0 {
            return fullText
        }
        return (fullText as NSString).replacingCharacters(in: markedRange, with: "")
    }
}

private class QuickActionSearchField: NSSearchField, NSSearchFieldDelegate {
    var onChange: ((String) -> Void)

    override var acceptsFirstResponder: Bool { true }

    init(text: String, placeholder: String, onChange: @escaping (String) -> Void) {
        self.onChange = onChange

        super.init(frame: .zero)

        if let cell = self.cell as? NSSearchFieldCell {
            cell.usesSingleLineMode = true
            cell.lineBreakMode = .byTruncatingHead
            cell.searchButtonCell = nil
            cell.cancelButtonCell = nil
        }

        self.delegate = self
        self.stringValue = text
        self.placeholderString = placeholder
        self.focusRingType = .none
        self.isBordered = false
        self.layer?.backgroundColor = .clear
        self.backgroundColor = .clear
        self.textColor = .textColor
        self.font = .systemFont(ofSize: 15)

        focusEditor()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func focusEditor() {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            self.window?.makeFirstResponder(self)
            if let editor = self.currentEditor() {
                let end = editor.string.count
                editor.selectedRange = NSMakeRange(end, 0)
            }
        }
    }

    override func textDidChange(_ notification: Notification) {
        onChange(stringValue)
    }
}

private struct QuickActionSearchFieldView: NSViewRepresentable {
    var text: String
    var placeholder: String
    var isVisible: Bool
    var onChange: (String) -> Void

    func makeNSView(context: Context) -> QuickActionSearchField {
        return QuickActionSearchField(text: text, placeholder: placeholder, onChange: onChange)
    }

    func updateNSView(_ nsView: QuickActionSearchField, context: Context) {
        nsView.onChange = onChange
        if nsView.placeholderString != placeholder {
            nsView.placeholderString = placeholder
        }
        if nsView.nonMarkedStringValue != text {
            nsView.stringValue = text
            nsView.currentEditor()?.scrollRangeToVisible(
                .init(location: nsView.stringValue.count, length: 0)
            )
            nsView.currentEditor()?.moveToEndOfLine(nsView.currentEditor())
        }
        if isVisible && nsView.window?.firstResponder != nsView.currentEditor() {
            nsView.focusEditor()
        }
    }
}

private struct WindowLayoutGlyph: View {
    var rect: CGRect

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let inset: CGFloat = 1.6
            let innerW = max(w - inset * 2, 1)
            let innerH = max(h - inset * 2, 1)

            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 2.8, style: .continuous)
                    .stroke(Color.primary.opacity(0.45), lineWidth: 1.1)

                RoundedRectangle(cornerRadius: 1.2, style: .continuous)
                    .fill(Color.primary.opacity(0.78))
                    .frame(
                        width: max(innerW * rect.width, 2.0),
                        height: max(innerH * rect.height, 2.0)
                    )
                    .offset(
                        x: inset + innerW * rect.minX,
                        y: inset + innerH * rect.minY
                    )
            }
        }
        .frame(width: 16, height: 12)
    }
}

private struct ActionOperationIcon: View {
    var action: QuickAction.Action

    var body: some View {
        ZStack {
            if let rect = layoutRect(for: action.operations.first) {
                WindowLayoutGlyph(rect: rect)
            } else {
                Image(systemName: symbolName(for: action.operations.first))
                    .font(.system(size: 11.5, weight: .medium))
                    .foregroundStyle(.primary.opacity(0.78))
            }
        }
        .frame(width: 18, height: 18)
    }

    private func layoutRect(for operation: QuickAction.Operation?) -> CGRect? {
        guard let operation else { return nil }
        switch operation.type {
        case .moveAndResizeToMaximize:
            return CGRect(x: 0, y: 0, width: 1, height: 1)
        case .moveAndResizeToTopHalf:
            return CGRect(x: 0, y: 0, width: 1, height: 0.5)
        case .moveAndResizeToBottomHalf:
            return CGRect(x: 0, y: 0.5, width: 1, height: 0.5)
        case .moveAndResizeToLeftHalf:
            return CGRect(x: 0, y: 0, width: 0.5, height: 1)
        case .moveAndResizeToRightHalf:
            return CGRect(x: 0.5, y: 0, width: 0.5, height: 1)

        case .moveAndResizeToTopThird:
            return CGRect(x: 0, y: 0, width: 1, height: 1.0 / 3.0)
        case .moveAndResizeToTopTwoThirds:
            return CGRect(x: 0, y: 0, width: 1, height: 2.0 / 3.0)
        case .moveAndResizeToBottomThird:
            return CGRect(x: 0, y: 2.0 / 3.0, width: 1, height: 1.0 / 3.0)
        case .moveAndResizeToBottomTwoThirds:
            return CGRect(x: 0, y: 1.0 / 3.0, width: 1, height: 2.0 / 3.0)
        case .moveAndResizeToLeftThird:
            return CGRect(x: 0, y: 0, width: 1.0 / 3.0, height: 1)
        case .moveAndResizeToLeftTwoThirds:
            return CGRect(x: 0, y: 0, width: 2.0 / 3.0, height: 1)
        case .moveAndResizeToRightThird:
            return CGRect(x: 2.0 / 3.0, y: 0, width: 1.0 / 3.0, height: 1)
        case .moveAndResizeToRightTwoThirds:
            return CGRect(x: 1.0 / 3.0, y: 0, width: 2.0 / 3.0, height: 1)
        case .moveAndResizeToHorizontalCenterThird:
            return CGRect(x: 1.0 / 3.0, y: 0, width: 1.0 / 3.0, height: 1)
        case .moveAndResizeToVerticalCenterThird:
            return CGRect(x: 0, y: 1.0 / 3.0, width: 1, height: 1.0 / 3.0)

        case .moveAndResizeToTopLeftQuarter:
            return CGRect(x: 0, y: 0, width: 0.5, height: 0.5)
        case .moveAndResizeToTopRightQuarter:
            return CGRect(x: 0.5, y: 0, width: 0.5, height: 0.5)
        case .moveAndResizeToBottomLeftQuarter:
            return CGRect(x: 0, y: 0.5, width: 0.5, height: 0.5)
        case .moveAndResizeToBottomRightQuarter:
            return CGRect(x: 0.5, y: 0.5, width: 0.5, height: 0.5)

        case .moveAndResizeToTopFourth:
            return CGRect(x: 0, y: 0, width: 1, height: 0.25)
        case .moveAndResizeToBottomFourth:
            return CGRect(x: 0, y: 0.75, width: 1, height: 0.25)
        case .moveAndResizeToLeftFourth:
            return CGRect(x: 0, y: 0, width: 0.25, height: 1)
        case .moveAndResizeToRightFourth:
            return CGRect(x: 0.75, y: 0, width: 0.25, height: 1)
        case .moveAndResizeToTopThreeFourths:
            return CGRect(x: 0, y: 0, width: 1, height: 0.75)
        case .moveAndResizeToBottomThreeFourths:
            return CGRect(x: 0, y: 0.25, width: 1, height: 0.75)
        case .moveAndResizeToLeftThreeFourths:
            return CGRect(x: 0, y: 0, width: 0.75, height: 1)
        case .moveAndResizeToRightThreeFourths:
            return CGRect(x: 0.25, y: 0, width: 0.75, height: 1)

        case .moveAndResizeToTopFifth:
            return CGRect(x: 0, y: 0, width: 1, height: 0.2)
        case .moveAndResizeToBottomFifth:
            return CGRect(x: 0, y: 0.8, width: 1, height: 0.2)
        case .moveAndResizeToLeftFifth:
            return CGRect(x: 0, y: 0, width: 0.2, height: 1)
        case .moveAndResizeToRightFifth:
            return CGRect(x: 0.8, y: 0, width: 0.2, height: 1)
        case .moveAndResizeToTopTwoFifths:
            return CGRect(x: 0, y: 0, width: 1, height: 0.4)
        case .moveAndResizeToBottomTwoFifths:
            return CGRect(x: 0, y: 0.6, width: 1, height: 0.4)
        case .moveAndResizeToLeftTwoFifths:
            return CGRect(x: 0, y: 0, width: 0.4, height: 1)
        case .moveAndResizeToRightTwoFifths:
            return CGRect(x: 0.6, y: 0, width: 0.4, height: 1)
        case .moveAndResizeToTopThreeFifths:
            return CGRect(x: 0, y: 0, width: 1, height: 0.6)
        case .moveAndResizeToBottomThreeFifths:
            return CGRect(x: 0, y: 0.4, width: 1, height: 0.6)
        case .moveAndResizeToLeftThreeFifths:
            return CGRect(x: 0, y: 0, width: 0.6, height: 1)
        case .moveAndResizeToRightThreeFifths:
            return CGRect(x: 0.4, y: 0, width: 0.6, height: 1)
        case .moveAndResizeToTopFourFifths:
            return CGRect(x: 0, y: 0, width: 1, height: 0.8)
        case .moveAndResizeToBottomFourFifths:
            return CGRect(x: 0, y: 0.2, width: 1, height: 0.8)
        case .moveAndResizeToLeftFourFifths:
            return CGRect(x: 0, y: 0, width: 0.8, height: 1)
        case .moveAndResizeToRightFourFifths:
            return CGRect(x: 0.2, y: 0, width: 0.8, height: 1)

        case .moveAndResizeToTopSixth:
            return CGRect(x: 0, y: 0, width: 1, height: 1.0 / 6.0)
        case .moveAndResizeToBottomSixth:
            return CGRect(x: 0, y: 5.0 / 6.0, width: 1, height: 1.0 / 6.0)
        case .moveAndResizeToLeftSixth:
            return CGRect(x: 0, y: 0, width: 1.0 / 6.0, height: 1)
        case .moveAndResizeToRightSixth:
            return CGRect(x: 5.0 / 6.0, y: 0, width: 1.0 / 6.0, height: 1)
        case .moveAndResizeToTopFiveSixths:
            return CGRect(x: 0, y: 0, width: 1, height: 5.0 / 6.0)
        case .moveAndResizeToBottomFiveSixths:
            return CGRect(x: 0, y: 1.0 / 6.0, width: 1, height: 5.0 / 6.0)
        case .moveAndResizeToLeftFiveSixths:
            return CGRect(x: 0, y: 0, width: 5.0 / 6.0, height: 1)
        case .moveAndResizeToRightFiveSixths:
            return CGRect(x: 1.0 / 6.0, y: 0, width: 5.0 / 6.0, height: 1)

        case .moveAndResizeToFrame:
            return customFrameRect(for: operation)

        case .moveToCenter:
            return CGRect(x: 0.2, y: 0.2, width: 0.6, height: 0.6)
        case .moveToCorner:
            switch operation.cornerType {
            case .topLeft:
                return CGRect(x: 0, y: 0, width: 0.45, height: 0.45)
            case .topRight:
                return CGRect(x: 0.55, y: 0, width: 0.45, height: 0.45)
            case .bottomLeft:
                return CGRect(x: 0, y: 0.55, width: 0.45, height: 0.45)
            case .bottomRight:
                return CGRect(x: 0.55, y: 0.55, width: 0.45, height: 0.45)
            }
        case .moveToEdge:
            switch operation.edgeType {
            case .top:
                return CGRect(x: 0.2, y: 0, width: 0.6, height: 0.42)
            case .bottom:
                return CGRect(x: 0.2, y: 0.58, width: 0.6, height: 0.42)
            case .left:
                return CGRect(x: 0, y: 0.2, width: 0.42, height: 0.6)
            case .right:
                return CGRect(x: 0.58, y: 0.2, width: 0.42, height: 0.6)
            }
        default:
            return nil
        }
    }

    private func customFrameRect(for operation: QuickAction.Operation) -> CGRect {
        let x: CGFloat
        let y: CGFloat
        switch operation.positionUnitType {
        case .percent:
            x = operation.positionPercent.width / 100.0
            y = operation.positionPercent.height / 100.0
        case .clip:
            x =
                operation.positionClipX.denominator > 0
                ? CGFloat(operation.positionClipX.numerator) / CGFloat(operation.positionClipX.denominator) : 0
            y =
                operation.positionClipY.denominator > 0
                ? CGFloat(operation.positionClipY.numerator) / CGFloat(operation.positionClipY.denominator) : 0
        case .px:
            x = 0.15
            y = 0.15
        }

        let w: CGFloat
        let h: CGFloat
        switch operation.sizeUnitType {
        case .percent:
            w = operation.sizePercent.width / 100.0
            h = operation.sizePercent.height / 100.0
        case .clip:
            w =
                operation.sizeClipX.denominator > 0
                ? CGFloat(operation.sizeClipX.numerator) / CGFloat(operation.sizeClipX.denominator) : 0.5
            h =
                operation.sizeClipY.denominator > 0
                ? CGFloat(operation.sizeClipY.numerator) / CGFloat(operation.sizeClipY.denominator) : 0.5
        case .px:
            w = 0.7
            h = 0.7
        }

        let clampedX = min(max(x, 0), 0.9)
        let clampedY = min(max(y, 0), 0.9)
        let clampedW = min(max(w, 0.15), 1 - clampedX)
        let clampedH = min(max(h, 0.15), 1 - clampedY)
        return CGRect(x: clampedX, y: clampedY, width: clampedW, height: clampedH)
    }

    private func symbolName(for operation: QuickAction.Operation?) -> String {
        guard let operation else { return "bolt.fill" }
        switch operation.type {
        case .moveToPosition, .moveByDistance:
            return "arrow.up.and.down.and.arrow.left.and.right"
        case .resizeToMaximize:
            return "arrow.up.left.and.arrow.down.right"
        case .resizeToHorizontalMaximize, .resizeToHorizontalHalf, .resizeToHorizontalThird,
            .resizeToHorizontalTwoThirds:
            return "arrow.left.and.right"
        case .resizeToVerticalMaximize, .resizeToVerticalHalf, .resizeToVerticalThird, .resizeToVerticalTwoThirds:
            return "arrow.up.and.down"
        case .resizeToSize:
            return "aspectratio"
        case .displayToNextScreen, .displayToPreviousScreen:
            return "display.2"
        case .displayToCustom:
            return "display"
        case .pair:
            switch operation.pairCurrentTo {
            case .moveAndResizeToTopHalf, .moveAndResizeToBottomHalf, .moveAndResizeToTopThird,
                .moveAndResizeToBottomThird, .moveAndResizeToTopTwoThirds, .moveAndResizeToBottomTwoThirds:
                return "rectangle.split.1x2"
            default:
                return "rectangle.split.2x1"
            }
        default:
            return "bolt.fill"
        }
    }
}

private struct ActionItem: View {
    var action: QuickAction.Action
    var selected: Bool

    @State private var hovered = false

    var body: some View {
        HStack(spacing: 10) {
            ActionOperationIcon(action: action)

            Text(action.name)
                .lineLimit(1)
                .font(.system(size: 13))
                .truncationMode(.middle)
                .foregroundStyle(Color(NSColor.textColor))

            Spacer()
        }
        .padding(8)
        .background(selected ? Color(.textColor).opacity(0.1) : hovered ? Color(.textColor).opacity(0.05) : .clear)
        .contentShape(Rectangle())
        .cornerRadius(8)
        .onHover { isHovered in
            withAnimation(.easeOut(duration: 0.1)) {
                hovered = isHovered
            }
        }
        .onTapGesture {
            QuickActionWindowController.shared.invoke(action: action)
        }
    }
}

class QuickActionListOperatorState: ObservableObject {
    @Published var visible: Bool = false

    public static let shared = QuickActionListOperatorState()

    private init() {}
}

struct QuickActionListOperator: View {
    var window: NSWindow?

    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var storage = Storage.shared
    @StateObject private var state = QuickActionListOperatorState.shared
    @AppStorage(Constants.quickActionsKey) private var actions = Constants.quickActionsDefaults

    @State private var selected: String? = nil
    @State private var searchKey = ""
    @State private var filtered: [QuickAction.Action] = []
    @State private var monitor: Any?

    var body: some View {
        VStack {
            VStack(spacing: 0) {
                HStack {
                    QuickActionSearchFieldView(
                        text: searchKey,
                        placeholder: String(localized: "Search for actions...", bundle: storage.localizedBundle),
                        isVisible: state.visible,
                        onChange: { searchKey = $0 }
                    )
                    if !searchKey.isEmpty {
                        Button(
                            action: {
                                searchKey = ""
                            },
                            label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle(.secondary)
                            }
                        )
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)

                Divider()

                HStack(spacing: 0) {
                    if filtered.isEmpty {
                        PlaceholderView(text: "No actions found")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        ScrollViewReader { proxy in
                            ScrollView {
                                LazyVStack(spacing: 0) {
                                    ForEach(filtered) { action in
                                        ActionItem(action: action, selected: action.id == selected)
                                            .id(action.id)
                                    }
                                }
                            }
                            .modifier(SearchScrollMargins())
                            .onChangeCompatible(of: selected) {
                                if let selected {
                                    proxy.scrollTo(selected)
                                }
                            }
                        }
                    }
                }
            }
            .background(
                colorScheme == .dark
                    ? Color.black.opacity(0.4)
                    : Color(NSColor.windowBackgroundColor).opacity(0.6)
            )
        }
        .ignoresSafeArea()
        .frame(width: 720, height: 420)
        .environment(\.locale, storage.locale)
        .background(VisualEffectView(material: .popover).ignoresSafeArea())
        .onAppear {
            checkSearchKey()
            if state.visible {
                activateSession()
            }
        }
        .onDisappear {
            deinitMonitor()
        }
        .onChangeCompatible(of: searchKey) {
            checkSearchKey()
        }
        .onChangeCompatible(of: state.visible) {
            if state.visible {
                activateSession()
            } else {
                deinitMonitor()
            }
        }
        .onChangeCompatible(of: actions) {
            checkSearchKey()
        }
    }

    func activateSession() {
        searchKey = ""
        checkSearchKey()
        initMonitor()
    }

    func checkSearchKey() {
        if searchKey.isEmpty {
            filtered = actions
        } else {
            filtered = actions.filter { action in
                searchKey.allSatisfy { char in
                    action.name.uppercased().firstIndex(of: char) != nil
                        || action.name.lowercased().firstIndex(of: char) != nil
                }
            }
        }
        selected = filtered.first?.id
    }

    func initMonitor() {
        deinitMonitor()
        monitor = NSEvent.addLocalMonitorForEvents(
            matching: .keyDown,
            handler: { event in
                if event.keyCode == KeyboardShortcuts.Key.escape.rawValue {
                    QuickActionWindowController.shared.invoke()
                    return nil
                }
                if event.keyCode == KeyboardShortcuts.Key.upArrow.rawValue {
                    self.select(next: false)
                    return nil
                }
                if event.keyCode == KeyboardShortcuts.Key.downArrow.rawValue {
                    self.select(next: true)
                    return nil
                }
                if event.keyCode == KeyboardShortcuts.Key.return.rawValue {
                    if let selected,
                        let action = self.filtered.first(where: { $0.id == selected })
                    {
                        QuickActionWindowController.shared.invoke(action: action)
                    }
                    return nil
                }
                return event
            })
    }

    func deinitMonitor() {
        if let monitor {
            NSEvent.removeMonitor(monitor)
        }
        monitor = nil
    }

    func select(next: Bool) {
        guard !filtered.isEmpty else {
            selected = nil
            return
        }
        guard
            let selected,
            let index = filtered.firstIndex(where: { selected == $0.id })
        else {
            self.selected = next ? filtered.first?.id : filtered.last?.id
            return
        }
        let nextIndex =
            next
            ? (index + 1) % filtered.count
            : (index - 1 + filtered.count) % filtered.count
        self.selected = filtered[nextIndex].id
    }
}

private struct SearchScrollMargins: ViewModifier {
    func body(content: Content) -> some View {
        if #available(macOS 14.0, *) {
            content
                .contentMargins(10, for: .scrollContent)
                .contentMargins(.vertical, 1, for: .scrollIndicators)
        } else {
            content
                .padding(10)
        }
    }
}

#Preview {
    QuickActionListOperator()
}
