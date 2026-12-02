import Foundation

enum TestCatalog {
    /// Shared instructions for Test#01 through Test#31 (from test01-31.txt).
    static let cardOrderInstructions01To31 = """
    Please present cards in the below orders.

    1. Mifare 7B UID
    2. ACOS-RT V1.09 (Type B)
    3. Suica
    4. Topaz
    5. Innovatron
    6. SRIX512
    7. PicoPass 2K
    8. NXP ICode SLIX
    9. CTS
    """

    /// Registry of implemented test cases keyed by 1-based test number.
    /// Additional tests (3...52) can be added directly to this dictionary.
    static let testsByNumber: [Int: TestCase] = [
        1: TestCase(
            id: 1,
            title: "Test_Case01",
            header: "Test_Case01\n===========\nHID_CCID\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 80 01 00 00 00 01 01 04 10 C3 0B 0E 05 2A 0A 3C 00 00 22 17 C5 38 87 0B 2E 34 0D 02 D0 AE 31 95 04 08 00 12 E0 C9 D7 A9 84 50 01 04 E0 F7 EB 82 0D "
        ),
        2: TestCase(
            id: 2,
            title: "Test_Case02",
            header: "Test_Case02\n===========\nCap_Off\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1e 65 ea a9 48 80\n01 00 00 00\n01 01 04 10 c3 0b 0e 05\n2a 0a 3c 00\n00 22 17 c5\n38 87 0b 2e 34 0d 02 d0\nae 31 95 04 08 00 12 e0\nc9 d7 a9 84 50 01 04 e0\nf7 eb 82 0d\n"
        )
    ]

    static func testCase(for number: Int) -> TestCase? {
        testsByNumber[number]
    }
}
