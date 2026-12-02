import Foundation

enum TestLanguage: String, CaseIterable, Identifiable, Equatable {
    case english = "English"
    case french = "French"
    case lithuanian = "Lithuanian"

    var id: String { rawValue }

    var displayName: String { rawValue }

    /// Maximum allowed test number for this language.
    /// English supports up to 52 tests; French and Lithuanian support up to 31.
    var maxTestNumber: Int {
        switch self {
        case .english:
            return 52
        case .french, .lithuanian:
            return 31
        }
    }

    /// Human-readable iOS Settings keyboard name shown in error messages.
    var keyboardDisplayName: String {
        switch self {
        case .english:
            return "English (US)"
        case .french:
            return "French (France)"
        case .lithuanian:
            return "Lithuanian"
        }
    }

    /// Normalized BCP-47 identifiers matched against UITextInputMode.primaryLanguage.
    var acceptedKeyboardIdentifiers: [String] {
        switch self {
        case .english:
            return ["en-us"]
        case .french:
            return ["fr-fr"]
        case .lithuanian:
            return ["lt-lt", "lt"]
        }
    }
}
