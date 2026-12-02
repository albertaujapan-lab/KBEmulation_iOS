import Foundation

enum TestNumberParseError: LocalizedError, Equatable {
    case emptyInput
    case invalidSyntax(String)
    case reversedRange(start: Int, end: Int)
    case belowMinimum(Int)
    case exceedsMaximum(value: Int, max: Int, language: TestLanguage)

    var errorDescription: String? {
        switch self {
        case .emptyInput:
            return "Warning: Please enter at least one test number (e.g. 1-20, 1,3,5, or 1-3, 6-8)."
        case .invalidSyntax(let token):
            return "Warning: Invalid test number syntax '\(token)'. Use numbers and ranges like 1-20 or 1,3,5."
        case .reversedRange(let start, let end):
            return "Warning: Invalid range '\(start)-\(end)'. The start number must be less than or equal to the end number."
        case .belowMinimum(let value):
            return "Warning: Test number \(value) is below the minimum value of 1."
        case .exceedsMaximum(let value, let max, let language):
            return "Warning: Test number \(value) exceeds the maximum allowed value of \(max) for \(language.displayName)."
        }
    }
}

enum TestNumberParser {
    static let minimumTestNumber = 1

    /// Parses a test specification such as "1-20", "1,3,5", or "1-3, 6-8" into a deduplicated, ascending array of test numbers.
    static func parse(_ rawInput: String, language: TestLanguage) -> Result<[Int], TestNumberParseError> {
        let trimmed = rawInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return .failure(.emptyInput)
        }

        let maxAllowed = language.maxTestNumber
        let segments = trimmed.split(separator: ",", omittingEmptySubsequences: false)
        var uniqueNumbers = Set<Int>()

        for rawSegment in segments {
            let segment = rawSegment.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !segment.isEmpty else {
                return .failure(.invalidSyntax(trimmed))
            }

            if segment.contains("-") {
                let bounds = segment.split(separator: "-", omittingEmptySubsequences: false)
                guard bounds.count == 2 else {
                    return .failure(.invalidSyntax(segment))
                }

                let startToken = bounds[0].trimmingCharacters(in: .whitespacesAndNewlines)
                let endToken = bounds[1].trimmingCharacters(in: .whitespacesAndNewlines)

                guard !startToken.isEmpty,
                      !endToken.isEmpty,
                      isAllAsciiDigits(startToken),
                      isAllAsciiDigits(endToken),
                      let start = Int(startToken),
                      let end = Int(endToken) else {
                    return .failure(.invalidSyntax(segment))
                }

                if start < minimumTestNumber {
                    return .failure(.belowMinimum(start))
                }
                if end < minimumTestNumber {
                    return .failure(.belowMinimum(end))
                }
                if start > end {
                    return .failure(.reversedRange(start: start, end: end))
                }
                if end > maxAllowed {
                    return .failure(.exceedsMaximum(value: end, max: maxAllowed, language: language))
                }

                for number in start...end {
                    uniqueNumbers.insert(number)
                }
            } else {
                guard isAllAsciiDigits(segment), let value = Int(segment) else {
                    return .failure(.invalidSyntax(segment))
                }

                if value < minimumTestNumber {
                    return .failure(.belowMinimum(value))
                }
                if value > maxAllowed {
                    return .failure(.exceedsMaximum(value: value, max: maxAllowed, language: language))
                }

                uniqueNumbers.insert(value)
            }
        }

        let sorted = uniqueNumbers.sorted()
        guard !sorted.isEmpty else {
            return .failure(.emptyInput)
        }

        return .success(sorted)
    }

    private static func isAllAsciiDigits(_ text: String) -> Bool {
        !text.isEmpty && text.allSatisfy { $0.isASCII && $0.isNumber }
    }
}
