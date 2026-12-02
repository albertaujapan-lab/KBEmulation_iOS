import UIKit
import XCTest
@testable import KBEmulation_iOS

@MainActor
private struct MockKeyboardService: KeyboardLanguageChecking {
    let installedLanguages: Set<TestLanguage>

    func isKeyboardInstalled(for language: TestLanguage) -> Bool {
        installedLanguages.contains(language)
    }

    func matchingInputMode(for language: TestLanguage) -> UITextInputMode? {
        nil
    }
}

@MainActor
final class TestRunnerViewModelTests: XCTestCase {
    func testMissingVirtualKeyboardStopsAndDisplaysError() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.selectLanguage(.french)

        XCTAssertTrue(vm.instructionsText.contains("French (France)"))
        XCTAssertFalse(vm.isRunning)

        vm.testNoInput = "1"
        vm.handleStartOrStopTapped()
        XCTAssertFalse(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)
    }

    func testUnimplementedTestHaltsExecution() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.testNoInput = "1-3"
        vm.handleStartOrStopTapped()

        XCTAssertFalse(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)
        XCTAssertTrue(vm.instructionsText.contains("#3"))
    }

    func testCase01ExactMatchIncludingTrailingSpace() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.testNoInput = "1"
        vm.handleStartOrStopTapped()

        XCTAssertTrue(vm.isRunning)
        XCTAssertTrue(vm.isCheckEnabled)
        XCTAssertEqual(vm.startStopButtonTitle, "Stop")
        XCTAssertTrue(vm.instructionsText.contains("Test_Case01"))
        XCTAssertTrue(vm.instructionsText.contains("HID_CCID"))

        let expected01 = TestCatalog.testCase(for: 1)!.expectedUID
        vm.uidText = expected01
        vm.handleCheckTapped()

        XCTAssertFalse(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)
        XCTAssertEqual(vm.startStopButtonTitle, "Start")
        XCTAssertEqual(vm.completedResults.count, 1)
        XCTAssertTrue(vm.completedResults[0].passed)
        XCTAssertTrue(vm.instructionsText.contains("PASS"))
    }

    func testCase01MissingTrailingSpaceFails() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.testNoInput = "1"
        vm.handleStartOrStopTapped()

        let expected01 = TestCatalog.testCase(for: 1)!.expectedUID
        vm.uidText = String(expected01.dropLast()) // remove trailing space
        vm.handleCheckTapped()

        XCTAssertEqual(vm.completedResults.count, 1)
        XCTAssertFalse(vm.completedResults[0].passed)
        XCTAssertTrue(vm.instructionsText.contains("FAIL"))
    }

    func testMultiTestFlowTest01AndTest02() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.testNoInput = "2, 1, 2" // unsorted + duplicate -> should run [1, 2]
        vm.handleStartOrStopTapped()

        XCTAssertEqual(vm.activeTestQueue, [1, 2])
        XCTAssertEqual(vm.currentTestNumber, 1)

        // Complete Test#01
        vm.uidText = TestCatalog.testCase(for: 1)!.expectedUID
        vm.handleCheckTapped()

        XCTAssertNotNil(vm.pendingNextAlert)
        XCTAssertTrue(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)

        // Advance to Test#02
        vm.advanceToNextTest()
        XCTAssertEqual(vm.currentTestNumber, 2)
        XCTAssertTrue(vm.uidText.isEmpty)
        XCTAssertTrue(vm.isCheckEnabled)
        XCTAssertTrue(vm.instructionsText.contains("Test_Case02"))
        XCTAssertTrue(vm.instructionsText.contains("Cap_Off"))

        // Complete Test#02
        vm.uidText = TestCatalog.testCase(for: 2)!.expectedUID
        vm.handleCheckTapped()

        XCTAssertFalse(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)
        XCTAssertEqual(vm.completedResults.count, 2)
        XCTAssertTrue(vm.completedResults.allSatisfy(\.passed))
        XCTAssertTrue(vm.instructionsText.contains("Summary"))
    }

    func testStopMidRunAbandonsExecution() {
        let vm = TestRunnerViewModel(keyboardService: MockKeyboardService(installedLanguages: [.english]))
        vm.testNoInput = "1-2"
        vm.handleStartOrStopTapped()
        XCTAssertTrue(vm.isRunning)

        vm.handleStartOrStopTapped() // tap Stop
        XCTAssertFalse(vm.isRunning)
        XCTAssertFalse(vm.isCheckEnabled)
        XCTAssertEqual(vm.startStopButtonTitle, "Start")
        XCTAssertFalse(vm.areConfigurationControlsDisabled)
        XCTAssertTrue(vm.instructionsText.contains("stopped"))
    }
}
