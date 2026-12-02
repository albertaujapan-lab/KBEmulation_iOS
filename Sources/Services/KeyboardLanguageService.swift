import UIKit

@MainActor
protocol KeyboardLanguageChecking {
    func isKeyboardInstalled(for language: TestLanguage) -> Bool
    func matchingInputMode(for language: TestLanguage) -> UITextInputMode?
}

@MainActor
struct SystemKeyboardLanguageService: KeyboardLanguageChecking {
    func isKeyboardInstalled(for language: TestLanguage) -> Bool {
        matchingInputMode(for: language) != nil
    }

    func matchingInputMode(for language: TestLanguage) -> UITextInputMode? {
        let accepted = language.acceptedKeyboardIdentifiers
        for mode in UITextInputMode.activeInputModes {
            guard let primary = mode.primaryLanguage else { continue }
            let normalized = primary
                .lowercased()
                .replacingOccurrences(of: "_", with: "-")
            if accepted.contains(normalized) {
                return mode
            }
        }
        return nil
    }
}
