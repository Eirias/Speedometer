//
//  SpeedometerView.swift
//  Speedometer
//
//  Created by Sebastian Volling on 06.08.25.
//

import Assets
import DesignSystem
import SwiftUI
import Redux

public struct SpeedometerView: View {
    @FocusState private var isTextFieldFocused: Bool
    @SwiftUI.State private var store: Store<SpeedometerState, Action> = .init(
        initialState: .init(),
        reducer: SpeedometerReducer(),
        middlewares: [SpeedometerMiddleware()]
    )

    public init() {}

    public var body: some View {
        VStack(spacing: Spacing.medium) {
            GaugeView(
                currentSpeed: store.currentSpeed,
                normalizedProgress: store.normalizedProgress,
                trimEnd: store.trimEnd,
                needleAngle: store.needleAngle,
                displayValue: store.displayValue,
                ticks: store.ticks
            )
            .frame(width: 328, height: 328)

            TextField(
                "",
                text: store.binding(extract: \.userInput, embed: { .updateTextField(userInput: $0)} ),
                prompt: Text("Enter Speed").foregroundStyle(Color.blueBase.opacity(0.5))
            )
            .focused($isTextFieldFocused)
            .foregroundStyle(Color.blueBase)
            .keyboardType(.numberPad)
            .font(.robotoBody)
            .multilineTextAlignment(.center)
            .padding(Padding.small)
            .background(
                RoundedRectangle(cornerRadius: CornerRadius.small)
                    .stroke(Color.blueBase, lineWidth: 1)
            )
            .disabled(!store.isInputTextFieldActive)

            VStack(spacing: Spacing.small) {
                button("Submit", perform: .startAnimation)
                    .disabled(!store.isSubmitButtonActive)
                button("Reset", perform: .reset)
                    .disabled(store.isSubmitButtonActive)
            }
        }
        .padding(Padding.small)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }

    private func button(_ text: String, perform action: Action) -> some View {
        Button {
            isTextFieldFocused = false
            performAction(action)
        } label: {
            Text(text)
                .contentShape(.rect)
                .foregroundStyle(Color.white)
                .frame(maxWidth: .infinity)
                .padding(Padding.small)
                .background(Color.blueBase)
                .font(.robotoBody)
                .cornerRadius(CornerRadius.small)
                .clipShape(RoundedRectangle(cornerRadius: CornerRadius.small))
        }
        .buttonStyle(.plain)
        .frame(height: ComponentHeight.default)
    }

    private func performAction(_ action: Action) {
        Task {
            await store.send(action)
        }
    }
}

#Preview {
    SpeedometerView()
}
