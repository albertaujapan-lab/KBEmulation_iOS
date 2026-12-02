import XCTest
@testable import KBEmulation_iOS

final class TestNumberParserTests: XCTestCase {
    func testRangeParsing() {
        let result = TestNumberParser.parse("1-5", language: .english)
        XCTAssertEqual(result, .success([1, 2, 3, 4, 5]))
    }

    func testCommaSeparatedParsing() {
        let result = TestNumberParser.parse("1,3,5", language: .english)
        XCTAssertEqual(result, .success([1, 3, 5]))
    }

    func testCombinedRangesWithWhitespace() {
        let result = TestNumberParser.parse("1-3, 6-8", language: .english)
        XCTAssertEqual(result, .success([1, 2, 3, 6, 7, 8]))
    }

    func testDeduplicationAndSorting() {
        let result = TestNumberParser.parse("3, 1, 5, 1, 3", language: .english)
        XCTAssertEqual(result, .success([1, 3, 5]))
    }

    func testLanguageMaximumBounds() {
        XCTAssertEqual(TestNumberParser.parse("52", language: .english), .success([52]))
        XCTAssertEqual(
            TestNumberParser.parse("53", language: .english),
            .failure(.exceedsMaximum(value: 53, max: 52, language: .english))
        )

        XCTAssertEqual(TestNumberParser.parse("31", language: .french), .success([31]))
        XCTAssertEqual(
            TestNumberParser.parse("32", language: .french),
            .failure(.exceedsMaximum(value: 32, max: 31, language: .french))
        )

        XCTAssertEqual(TestNumberParser.parse("31", language: .lithuanian), .success([31]))
        XCTAssertEqual(
            TestNumberParser.parse("32", language: .lithuanian),
            .failure(.exceedsMaximum(value: 32, max: 31, language: .lithuanian))
        )
    }

    func testInvalidSyntaxCases() {
        XCTAssertEqual(TestNumberParser.parse("", language: .english), .failure(.emptyInput))
        XCTAssertEqual(TestNumberParser.parse("   ", language: .english), .failure(.emptyInput))
        XCTAssertEqual(TestNumberParser.parse("abc", language: .english), .failure(.invalidSyntax("abc")))
        XCTAssertEqual(TestNumberParser.parse("5-2", language: .english), .failure(.reversedRange(start: 5, end: 2)))
        XCTAssertEqual(TestNumberParser.parse("1-", language: .english), .failure(.invalidSyntax("1-")))
        XCTAssertEqual(TestNumberParser.parse("0", language: .english), .failure(.belowMinimum(0)))
        XCTAssertEqual(TestNumberParser.parse("0-3", language: .english), .failure(.belowMinimum(0)))
    }
}
