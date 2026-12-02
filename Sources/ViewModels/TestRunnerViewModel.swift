import Combine
import Foundation
import UIKit

struct TestResultAlert: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let message: String
}

@MainActor
final class TestRunnerViewModel: ObservableObject {
    @Published var testNoInput: String = ""
    @Published var selectedLanguage: TestLanguage = .english
    @Published var instructionsText: String = ""
    @Published var uidText: String = ""
    @Published private(set) var isRunning: Bool = false
    @Published private(set) var isCheckEnabled: Bool = false
    @Published var isUIDFocused: Bool = false
    @Published var pendingNextAlert: TestResultAlert?
    @Published private(set) var preferredInputMode: UITextInputMode?
    @Published private(set) var completedResults: [TestExecutionResult] = []
    @Published private(set) var activeTestQueue: [Int] = []
    @Published private(set) var currentTestIndex: Int = 0

    private let keyboardService: KeyboardLanguageChecking
    private let testProvider: (Int) -> TestCase?

    init(
        keyboardService: KeyboardLanguageChecking? = nil,
        testProvider: @escaping (Int) -> TestCase? = TestCatalog.testCase(for:)
    ) {
        let resolvedKeyboardService = keyboardService ?? SystemKeyboardLanguageService()
        self.keyboardService = resolvedKeyboardService
        self.testProvider = testProvider
        self.preferredInputMode = resolvedKeyboardService.matchingInputMode(for: .english)
    }

    var startStopButtonTitle: String {
        isRunning ? "Stop" : "Start"
    }

    var areConfigurationControlsDisabled: Bool {
        isRunning
    }

    var currentTestNumber: Int? {
        guard isRunning, currentTestIndex < activeTestQueue.count else { return nil }
        return activeTestQueue[currentTestIndex]
    }

    // MARK: - Language Selection (Item 18)

    func selectLanguage(_ language: TestLanguage) {
        selectedLanguage = language
        preferredInputMode = keyboardService.matchingInputMode(for: language)

        if !keyboardService.isKeyboardInstalled(for: language) {
            if isRunning {
                resetRunState()
            }
            instructionsText = missingKeyboardErrorMessage(for: language)
        }
    }

    // MARK: - Start / Stop (Items 09-13, 17, 18)

    func handleStartOrStopTapped() {
        if isRunning {
            stopExecution()
        } else {
            startExecution()
        }
    }

    func startExecution() {
        preferredInputMode = keyboardService.matchingInputMode(for: selectedLanguage)

        // Item 18: Check whether the selected virtual keyboard is installed
        guard keyboardService.isKeyboardInstalled(for: selectedLanguage) else {
            resetRunState()
            instructionsText = missingKeyboardErrorMessage(for: selectedLanguage)
            return
        }

        // Items 09 & 10: Validate test number syntax, count > 0, and language max limit
        let parseResult = TestNumberParser.parse(testNoInput, language: selectedLanguage)
        let selectedTests: [Int]
        switch parseResult {
        case .success(let tests):
            selectedTests = tests
        case .failure(let error):
            instructionsText = error.localizedDescription
            return
        }

        // Item 17: Stop execution if any requested test is not implemented yet
        let unimplemented = selectedTests.filter { testProvider($0) == nil }
        if !unimplemented.isEmpty {
            let listText = unimplemented.map { "#\($0)" }.joined(separator: ", ")
            resetRunState()
            instructionsText = "Stopped: Test \(listText) not implemented yet. Execution halted."
            return
        }

        // Items 11, 12, 13: Clear both TextViews, disable Test No & Language, switch Start -> Stop, enable Check, focus TextView#2
        instructionsText = ""
        uidText = ""
        completedResults = []
        activeTestQueue = selectedTests
        currentTestIndex = 0
        isRunning = true
        isCheckEnabled = true

        loadCurrentTest()
    }

    func stopExecution() {
        resetRunState()
        instructionsText = "Execution stopped by user."
    }

    // MARK: - Check & Advance (Items 14-15)

    func handleCheckTapped() {
        guard isRunning,
              currentTestIndex < activeTestQueue.count,
              let testCase = testProvider(activeTestQueue[currentTestIndex]) else {
            resetRunState()
            return
        }

        // Item 14: Exact comparison including leading/trailing newlines, spaces, tabs, and case
        let isExactMatch = uidText.utf8.elementsEqual(testCase.expectedUID.utf8)

        let result = TestExecutionResult(
            id: testCase.id,
            testTitle: testCase.title,
            passed: isExactMatch,
            expected: testCase.expectedUID,
            actual: uidText
        )
        completedResults.append(result)

        // Item 15: Display result in TextView#1
        instructionsText = result.detailedReport

        let hasRemainingTests = (currentTestIndex + 1) < activeTestQueue.count
        if hasRemainingTests {
            isCheckEnabled = false
            isUIDFocused = false
            pendingNextAlert = TestResultAlert(
                title: "\(testCase.title): \(result.statusLabel)",
                message: result.detailedReport
            )
        } else {
            finishExecution(lastResult: result)
        }
    }

    func advanceToNextTest() {
        guard pendingNextAlert != nil else { return }
        pendingNextAlert = nil
        guard isRunning else { return }

        currentTestIndex += 1
        guard currentTestIndex < activeTestQueue.count else {
            resetRunState()
            return
        }

        // Item 15: Clear content of both TextViews and continue to next test
        instructionsText = ""
        uidText = ""
        isCheckEnabled = true

        loadCurrentTest()
    }

    // MARK: - Private Helpers

    private func loadCurrentTest() {
        guard currentTestIndex < activeTestQueue.count else {
            resetRunState()
            return
        }

        let testNumber = activeTestQueue[currentTestIndex]
        guard let testCase = testProvider(testNumber) else {
            resetRunState()
            instructionsText = "Stopped: Test #\(testNumber) not implemented yet. Execution halted."
            return
        }

        preferredInputMode = keyboardService.matchingInputMode(for: selectedLanguage)
        instructionsText = testCase.fullInstructionText
        uidText = ""
        isCheckEnabled = true
        isUIDFocused = true
    }

    private func finishExecution(lastResult: TestExecutionResult) {
        let finalResults = completedResults
        resetRunState()

        if finalResults.count <= 1 {
            instructionsText = lastResult.detailedReport
        } else {
            let summaryLines = finalResults.map(\.summaryLine).joined(separator: "\n")
            instructionsText = """
            \(lastResult.detailedReport)

            === Summary ===
            \(summaryLines)
            """
        }
    }

    private func resetRunState() {
        isRunning = false
        isCheckEnabled = false
        isUIDFocused = false
        pendingNextAlert = nil
        activeTestQueue = []
        currentTestIndex = 0
    }

    private func missingKeyboardErrorMessage(for language: TestLanguage) -> String {
        """
        Error: Virtual keyboard '\(language.keyboardDisplayName)' is not installed.
        Please enable it in iOS Settings > General > Keyboard > Keyboards and try again.
        """
    }
}
