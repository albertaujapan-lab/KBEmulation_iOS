import SwiftUI
import UIKit

/// Custom UITextView tailored for verbatim HID keyboard input and virtual keyboard language hints.
final class CustomHIDTextView: UITextView {
    var preferredInputMode: UITextInputMode?

    override var textInputMode: UITextInputMode? {
        if let preferredInputMode {
            return preferredInputMode
        }
        return super.textInputMode
    }

    override var keyCommands: [UIKeyCommand]? {
        let tabCommand = UIKeyCommand(
            input: "\t",
            modifierFlags: [],
            action: #selector(handleTabKey)
        )
        tabCommand.wantsPriorityOverSystemBehavior = true

        let shiftTabCommand = UIKeyCommand(
            input: "\t",
            modifierFlags: .shift,
            action: #selector(handleTabKey)
        )
        shiftTabCommand.wantsPriorityOverSystemBehavior = true

        let shiftEnterCommand = UIKeyCommand(
            input: "\r",
            modifierFlags: .shift,
            action: #selector(handleShiftEnterKey)
        )
        shiftEnterCommand.wantsPriorityOverSystemBehavior = true

        var commands = [tabCommand, shiftTabCommand, shiftEnterCommand]
        if let superCommands = super.keyCommands {
            commands.append(contentsOf: superCommands)
        }
        return commands
    }

    @objc private func handleTabKey() {
        guard isEditable, isFirstResponder else { return }
        insertText("\t")
    }

    @objc private func handleShiftEnterKey() {
        guard isEditable, isFirstResponder else { return }
        insertText("\n")
    }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        guard isEditable, isFirstResponder else {
            super.pressesBegan(presses, with: event)
            return
        }

        var unhandledPresses = Set<UIPress>()

        for press in presses {
            guard let key = press.key else {
                unhandledPresses.insert(press)
                continue
            }

            let modifiers = key.modifierFlags.intersection([.shift, .control, .alternate, .command])

            // Item 16: Intercept Tab and Shift+Tab so iOS does not move focus, and insert literal "\t".
            if key.keyCode == .keyboardTab && (modifiers.isEmpty || modifiers == .shift) {
                insertText("\t")
                continue
            }

            // Item 16: Intercept Shift+Enter (main return or keypad enter) and insert "\n".
            if (key.keyCode == .keyboardReturnOrEnter || key.keyCode == .keyboardKeypadEnter) && modifiers == .shift {
                insertText("\n")
                continue
            }

            unhandledPresses.insert(press)
        }

        if !unhandledPresses.isEmpty {
            super.pressesBegan(unhandledPresses, with: event)
        }
    }
}

/// Editable, word-wrapped, scrollable, selectable, copyable TextView#2 (UID) with raw HID capture.
struct UIDTextView: UIViewRepresentable {
    @Binding var text: String
    @Binding var isFocused: Bool
    let preferredInputMode: UITextInputMode?

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> CustomHIDTextView {
        let textView = CustomHIDTextView()
        textView.delegate = context.coordinator
        textView.isEditable = true
        textView.isSelectable = true
        textView.isScrollEnabled = true
        textView.alwaysBounceVertical = true
        textView.font = UIFont.monospacedSystemFont(ofSize: 14, weight: .regular)
        textView.textColor = UIColor.label
        textView.backgroundColor = UIColor.systemBackground
        textView.textContainerInset = UIEdgeInsets(top: 10, left: 8, bottom: 10, right: 8)
        textView.textContainer.lineBreakMode = .byWordWrapping
        textView.textContainer.widthTracksTextView = true

        // Disable all iOS text mutations so HID keyboard input is captured verbatim.
        textView.autocorrectionType = .no
        textView.autocapitalizationType = .none
        textView.spellCheckingType = .no
        textView.smartQuotesType = .no
        textView.smartDashesType = .no
        textView.smartInsertDeleteType = .no
        textView.keyboardType = .default
        textView.returnKeyType = .default
        if #available(iOS 17.0, *) {
            textView.inlinePredictionType = .no
        }

        textView.preferredInputMode = preferredInputMode
        return textView
    }

    func updateUIView(_ uiView: CustomHIDTextView, context: Context) {
        context.coordinator.parent = self

        let currentLang = uiView.preferredInputMode?.primaryLanguage
        let targetLang = preferredInputMode?.primaryLanguage
        if currentLang != targetLang || (uiView.preferredInputMode == nil) != (preferredInputMode == nil) {
            uiView.preferredInputMode = preferredInputMode
            if uiView.isFirstResponder {
                uiView.reloadInputViews()
            }
        }

        if uiView.markedTextRange == nil && uiView.text != text {
            uiView.text = text
        }

        if isFocused && !uiView.isFirstResponder {
            DispatchQueue.main.async {
                if uiView.window != nil && self.isFocused && !uiView.isFirstResponder {
                    uiView.becomeFirstResponder()
                }
            }
        } else if !isFocused && uiView.isFirstResponder {
            DispatchQueue.main.async {
                if !self.isFocused && uiView.isFirstResponder {
                    uiView.resignFirstResponder()
                }
            }
        }
    }

    final class Coordinator: NSObject, UITextViewDelegate {
        var parent: UIDTextView

        init(_ parent: UIDTextView) {
            self.parent = parent
        }

        func textViewDidChange(_ textView: UITextView) {
            let newText = textView.text ?? ""
            if parent.text != newText {
                parent.text = newText
            }
        }

        func textViewDidBeginEditing(_ textView: UITextView) {
            DispatchQueue.main.async {
                if !self.parent.isFocused {
                    self.parent.isFocused = true
                }
            }
        }

        func textViewDidEndEditing(_ textView: UITextView) {
            DispatchQueue.main.async {
                if self.parent.isFocused {
                    self.parent.isFocused = false
                }
            }
        }
    }
}
