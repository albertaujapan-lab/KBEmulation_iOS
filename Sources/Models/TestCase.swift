import Foundation

struct TestCase: Equatable, Identifiable {
    let id: Int
    let title: String
    let header: String
    let instructions: String
    let expectedUID: String

    var fullInstructionText: String {
        header + instructions
    }
}

struct TestExecutionResult: Equatable, Identifiable {
    let id: Int
    let testTitle: String
    let passed: Bool
    let expected: String
    let actual: String

    var statusLabel: String {
        passed ? "PASS" : "FAIL"
    }

    var summaryLine: String {
        "\(testTitle): \(statusLabel)"
    }

    var detailedReport: String {
        if passed {
            return "\(testTitle): PASS"
        }
        return """
        \(testTitle): FAIL

        Expected (\(expected.count) chars):
        \(Self.visualizeWhitespace(expected))

        Actual (\(actual.count) chars):
        \(Self.visualizeWhitespace(actual))
        """
    }

    /// Makes invisible characters (tabs, newlines, trailing spaces) visible for easier debugging.
    static func visualizeWhitespace(_ text: String) -> String {
        text
            .replacingOccurrences(of: "\t", with: "\\t")
            .replacingOccurrences(of: "\r", with: "\\r")
            .replacingOccurrences(of: "\n", with: "\\n\n")
    }
}
