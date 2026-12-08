import Combine
//
//  ClipPicker.swift
//  Clippper
//
//  Created by INCHMAN1900 on 2024/4/28.
//
import SwiftUI

struct ClipPicker: View {
    @Binding var value: Clip
    var canBeZero = false

    @State var showSheet = false
    @State var message: String? = nil

    var body: some View {
        Button(
            action: {
                showSheet.toggle()
            },
            label: {
                Text("\(value.numerator)/\(value.denominator)")
                    .frame(maxWidth: .infinity)
            }
        )
        .sheet(
            isPresented: $showSheet,
            content: {
                VStack {
                    VStack {
                        HStack {
                            Text("Numerator")
                            Spacer()
                            Picker(
                                selection: $value.numerator,
                                content: {
                                    if canBeZero {
                                        ForEach(
                                            0..<17,
                                            content: { v in
                                                Text(v.description)
                                                    .tag(v)
                                            })
                                    } else {
                                        ForEach(
                                            1..<17,
                                            content: { v in
                                                Text(v.description)
                                                    .tag(v)
                                            })
                                    }
                                },
                                label: {
                                    EmptyView()
                                })
                        }

                        Divider()

                        HStack {
                            Text("Denominator")
                            Spacer()
                            Picker(
                                selection: $value.denominator,
                                content: {
                                    ForEach(
                                        1..<17,
                                        content: { v in
                                            Text(v.description)
                                                .tag(v)
                                        })
                                },
                                label: {
                                    EmptyView()
                                })
                        }
                    }
                    .frame(width: 200)

                    if let message {
                        HStack {
                            Text(message)
                                .lineLimit(2)
                                .fixedSize()
                        }
                        .frame(alignment: .leading)
                        .padding(.top, 24)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .onChangeCompatible(
                    of: value,
                    perform: {
                        checkIsValid()
                    })
            }
        )
        .frame(width: 60)
    }

    func checkIsValid() {
        if value.numerator > value.denominator {
            message = "This would lead to unpredictable result"
        } else {
            message = nil
        }
    }
}

#Preview {
    ClipPicker(value: .constant(.init(numerator: 1, denominator: 16)))
}
