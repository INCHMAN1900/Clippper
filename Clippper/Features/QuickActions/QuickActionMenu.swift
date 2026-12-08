//
//  QuickActionMenu.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/5/31.
//
import SwiftUI

struct QuickActionMenuLabel: View {
    var label: LocalizedStringKey?
    var labelString: String?
    var labelWidth: CGFloat? = nil

    @State private var hovered = false

    init(_ label: LocalizedStringKey, labelWidth: CGFloat? = nil) {
        self.label = label
        self.labelWidth = labelWidth
    }

    init(_ labelString: String, labelWidth: CGFloat? = nil) {
        self.labelString = labelString
        self.labelWidth = labelWidth
    }

    var body: some View {
        HStack(spacing: 4) {
            if let label {
                Text(label)
                    .frame(width: labelWidth, alignment: .trailing)
            } else if let labelString {
                Text(labelString)
                    .frame(width: labelWidth, alignment: .trailing)
            }
            Image(systemName: "chevron.down")
                .resizable()
                .scaledToFit()
                .font(.system(size: 10, weight: .bold))
                .frame(width: 8, height: 8)
                .padding(4.5)
                .background(Color(nsColor: .textColor).opacity(hovered ? 0.2 : 0.1))
                .clipShape(RoundedRectangle(cornerRadius: 4))
        }
        .onHover(perform: { hovered = $0 })
    }
}

struct QuickActionMenu<OptionType: Hashable>: View {
    @Binding var value: OptionType
    var getLabel: ((OptionType) -> LocalizedStringKey)? = nil
    var getRawLabel: ((OptionType) -> String)? = nil
    var labelWidth: CGFloat? = nil
    var useButton: Bool = false
    var onClick: ((OptionType) -> Void)? = nil

    private var options: [(label: LocalizedStringKey, types: [OptionType])] = []
    private var multipleLevelOptions: [(label: LocalizedStringKey, types: [[OptionType]])]? = nil
    private var singleLevelOptions: [OptionType]? = nil
    private var multipleLevelFlatOptions: [[OptionType]]? = nil

    init(
        options: [(label: LocalizedStringKey, types: [OptionType])],
        value: Binding<OptionType>,
        getLabel: ((OptionType) -> LocalizedStringKey)? = nil,
        getRawLabel: ((OptionType) -> String)? = nil
    ) {
        self._value = value
        self.options = options
        self.getLabel = getLabel
        self.getRawLabel = getRawLabel
    }

    init(
        options: [OptionType],
        value: Binding<OptionType>,
        getLabel: ((OptionType) -> LocalizedStringKey)? = nil,
        getRawLabel: ((OptionType) -> String)? = nil,
        labelWidth: CGFloat? = nil
    ) {
        self._value = value
        self.singleLevelOptions = options
        self.getLabel = getLabel
        self.getRawLabel = getRawLabel
        self.labelWidth = labelWidth
    }

    init(
        options: [(label: LocalizedStringKey, types: [[OptionType]])],
        value: Binding<OptionType>,
        getLabel: ((OptionType) -> LocalizedStringKey)? = nil,
        getRawLabel: ((OptionType) -> String)? = nil
    ) {
        self._value = value
        self.multipleLevelOptions = options
        self.getLabel = getLabel
        self.getRawLabel = getRawLabel
    }

    init(
        options: [(label: LocalizedStringKey, types: [[OptionType]])],
        value: Binding<OptionType>,
        getLabel: ((OptionType) -> LocalizedStringKey)? = nil,
        getRawLabel: ((OptionType) -> String)? = nil,
        onClick: ((OptionType) -> Void)? = nil
    ) {
        self._value = value
        self.multipleLevelOptions = options
        self.getLabel = getLabel
        self.getRawLabel = getRawLabel
        self.onClick = onClick
        self.useButton = onClick != nil
    }

    init(
        options: [[OptionType]],
        value: Binding<OptionType>,
        getLabel: ((OptionType) -> LocalizedStringKey)? = nil,
        getRawLabel: ((OptionType) -> String)? = nil
    ) {
        self._value = value
        self.multipleLevelFlatOptions = options
        self.getLabel = getLabel
        self.getRawLabel = getRawLabel
    }

    var body: some View {
        Menu(
            content: {
                if let singleLevelOptions {
                    ForEach(singleLevelOptions, id: \.self) { option in
                        getMenuItem(option: option)
                    }
                } else if let multipleLevelOptions {
                    ForEach(
                        multipleLevelOptions, id: \.types,
                        content: { section in
                            let label = section.label
                            let types = section.types
                            if types.count == 1 && types[0].count == 1 {
                                getMenuItem(option: types[0][0])
                            } else {
                                Menu(label) {
                                    ForEach(types, id: \.self) { itypes in
                                        ForEach(itypes, id: \.self) { actionType in
                                            getMenuItem(option: actionType)
                                        }
                                        if types.firstIndex(of: itypes) != types.count - 1 {
                                            Divider()
                                        }
                                    }
                                }
                            }
                        })
                } else if let multipleLevelFlatOptions {
                    ForEach(multipleLevelFlatOptions, id: \.self) { itypes in
                        ForEach(itypes, id: \.self) { actionType in
                            getMenuItem(option: actionType)
                        }
                        if multipleLevelFlatOptions.firstIndex(of: itypes) != multipleLevelFlatOptions.count - 1 {
                            Divider()
                        }
                    }
                } else {
                    ForEach(
                        options, id: \.types,
                        content: { section in
                            let label = section.label
                            let types = section.types
                            if types.count == 1 {
                                getMenuItem(option: types[0])
                            } else {
                                Menu(label) {
                                    ForEach(types, id: \.self) { actionType in
                                        getMenuItem(option: actionType)
                                    }
                                }
                            }
                        })
                }
            },
            label: {
                if useButton {
                    IconButtonLabel(icon: "plus")
                } else if let getLabel {
                    QuickActionMenuLabel(getLabel(value), labelWidth: labelWidth)
                } else if let getRawLabel {
                    QuickActionMenuLabel(getRawLabel(value), labelWidth: labelWidth)
                }
            }
        )
        .buttonStyle(.plain)
    }

    @ViewBuilder
    func getMenuItem(option: OptionType) -> some View {
        Button(
            action: {
                value = option
                if let onClick {
                    onClick(option)
                }
            },
            label: {
                getLabelText(value: option)
            })
    }

    @ViewBuilder
    func getLabelText(value: OptionType) -> some View {
        if let getLabel {
            Text(getLabel(value))
        } else if let getRawLabel {
            Text(getRawLabel(value))
        }
    }
}

#Preview {
    QuickActionMenu<QuickAction.OperationType>(
        options: [(label: "Halves", types: [.moveAndResizeToLeftHalf, .moveAndResizeToRightHalf])],
        value: .constant(.moveToCenter)
    )
}
