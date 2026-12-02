import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = TestRunnerViewModel()

    private var languageBinding: Binding<TestLanguage> {
        Binding(
            get: { viewModel.selectedLanguage },
            set: { viewModel.selectLanguage($0) }
        )
    }

    var body: some View {
        GeometryReader { geometry in
            let isLandscape = geometry.size.width > geometry.size.height

            VStack(spacing: 12) {
                if isLandscape {
                    landscapeHeader
                    landscapeTextViews
                } else {
                    portraitHeader
                    portraitTextViews
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
        .alert(
            viewModel.pendingNextAlert?.title ?? "",
            isPresented: Binding(
                get: { viewModel.pendingNextAlert != nil },
                set: { isPresented in
                    if !isPresented {
                        viewModel.advanceToNextTest()
                    }
                }
            ),
            presenting: viewModel.pendingNextAlert
        ) { _ in
            Button("Next") {
                viewModel.advanceToNextTest()
            }
        } message: { alert in
            Text(alert.message)
        }
    }

    // MARK: - Portrait Controls & Panels (Item 07)

    private var portraitHeader: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                testNoControl
                Spacer(minLength: 4)
                languageControl
            }

            HStack {
                startStopButton
                Spacer()
                checkButton
            }
        }
    }

    private var portraitTextViews: some View {
        VStack(spacing: 12) {
            instructionsPanel
            uidPanel
        }
    }

    // MARK: - Landscape Controls & Panels (Item 08)

    private var landscapeHeader: some View {
        HStack(spacing: 12) {
            testNoControl
            languageControl
            Spacer(minLength: 8)
            startStopButton
            checkButton
        }
    }

    private var landscapeTextViews: some View {
        HStack(spacing: 12) {
            instructionsPanel
            uidPanel
        }
    }

    // MARK: - Reusable Controls

    private var testNoControl: some View {
        HStack(spacing: 6) {
            Text("Test No :")
                .font(.subheadline.weight(.medium))
                .fixedSize()

            TextField("1-20", text: $viewModel.testNoInput)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.numbersAndPunctuation)
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.never)
                .frame(minWidth: 80, maxWidth: 140)
                .disabled(viewModel.areConfigurationControlsDisabled)
        }
    }

    private var languageControl: some View {
        HStack(spacing: 6) {
            Text("Language:")
                .font(.subheadline.weight(.medium))
                .fixedSize()

            Picker("Language", selection: languageBinding) {
                ForEach(TestLanguage.allCases) { language in
                    Text(language.displayName).tag(language)
                }
            }
            .pickerStyle(.menu)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(uiColor: .secondarySystemBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color(uiColor: .separator), lineWidth: 1)
            )
            .disabled(viewModel.areConfigurationControlsDisabled)
        }
    }

    private var startStopButton: some View {
        Button {
            viewModel.handleStartOrStopTapped()
        } label: {
            Text(viewModel.startStopButtonTitle)
                .frame(minWidth: 76)
        }
        .buttonStyle(.borderedProminent)
        .tint(viewModel.isRunning ? .red : .accentColor)
    }

    private var checkButton: some View {
        Button {
            viewModel.handleCheckTapped()
        } label: {
            Text("Check")
                .frame(minWidth: 76)
        }
        .buttonStyle(.borderedProminent)
        .tint(.green)
        .disabled(!viewModel.isCheckEnabled)
    }

    // MARK: - TextView Panels

    private var instructionsPanel: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Instructions")
                .font(.headline)

            InstructionsTextView(text: viewModel.instructionsText)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(uiColor: .separator), lineWidth: 1)
                )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var uidPanel: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("UID")
                .font(.headline)

            UIDTextView(
                text: $viewModel.uidText,
                isFocused: $viewModel.isUIDFocused,
                preferredInputMode: viewModel.preferredInputMode
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(
                        viewModel.isUIDFocused ? Color.accentColor : Color(uiColor: .separator),
                        lineWidth: viewModel.isUIDFocused ? 2 : 1
                    )
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
