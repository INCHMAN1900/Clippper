import Combine
//
//  UnitEditor.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/28.
//
import SwiftUI

private let pickerWidth: CGFloat = 60

class Formatter {
    public static let shared = Formatter()

    let decimal = NumberFormatter()

    private init() {
        decimal.numberStyle = .decimal
    }
}

struct ActionNumberField: View {
    @Binding var value: CGFloat
    @FocusState private var focused: Bool

    var body: some View {
        ZStack {
            TextField("", value: $value, formatter: Formatter.shared.decimal)
                .frame(width: pickerWidth)
                .focused($focused, equals: true)
                .textFieldStyle(.roundedBorder)
                .multilineTextAlignment(.center)
                .onSubmit {
                    focused = false
                }

            if !focused {
                Button(
                    action: {
                        focused = true
                    },
                    label: {
                        Text("Button")
                            .opacity(0.01)
                    }
                )
                .buttonStyle(.plain)
                .frame(width: pickerWidth)
            }
        }
    }
}

struct UnitValuePicker: View {
    @Binding var unitType: QuickAction.UnitTypes
    @Binding var ptValue: CGSize
    @Binding var percentValue: CGSize
    @Binding var clipValueX: Clip
    @Binding var clipValueY: Clip
    var canBeZero = false

    @State var ptX: Float = 0
    @State var ptY: Float = 0
    @State var percentX: Float = 0
    @State var percentY: Float = 0

    var body: some View {
        HStack {
            Text("using:")
            QuickActionMenu(
                options: QuickAction.UnitTypes.allCases, value: $unitType, getLabel: { $0.getLabel() }, labelWidth: 24
            )
            .padding(.trailing, 8)
            if unitType == .clip {
                Text("x:")
                ClipPicker(value: $clipValueX, canBeZero: canBeZero)
                    .frame(width: pickerWidth, alignment: .leading)
                Text("y:")
                ClipPicker(value: $clipValueY, canBeZero: canBeZero)
                    .frame(width: pickerWidth, alignment: .leading)
            }
            if unitType == .px {
                Text("x:")
                ActionNumberField(value: $ptValue.width)
                Text("y:")
                ActionNumberField(value: $ptValue.height)
            }
            if unitType == .percent {
                Text("x:")
                ActionNumberField(value: $percentValue.width)
                Text("y:")
                ActionNumberField(value: $percentValue.height)
            }
        }
        .frame(width: 280, alignment: .trailing)
    }
}

#Preview {
    HStack {
        UnitValuePicker(
            unitType: .constant(.px),
            ptValue: .constant(CGSize(width: 300, height: 300)),
            percentValue: .constant(CGSize(width: 50, height: 50)),
            clipValueX: .constant(.init(numerator: 1, denominator: 1)),
            clipValueY: .constant(.init(numerator: 1, denominator: 3)))
    }.frame(width: 300, height: 200)
}
