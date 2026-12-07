import AppKit
import SwiftUI

struct MainWindowView: View {
    @Environment(\.colorScheme) private var colorScheme
    @ObservedObject var appViewModel: AppViewModel
    @StateObject var viewModel: MainWindowViewModel
    @ObservedObject private var sponsorNudge = SponsorNudgeController.shared

    let runningSidebarWidth: CGFloat = 300

    var isDarkMode: Bool {
        colorScheme == .dark
    }

    init(appViewModel: AppViewModel) {
        self.appViewModel = appViewModel
        _viewModel = StateObject(wrappedValue: MainWindowViewModel(store: appViewModel.managedAppsStore))
    }

    var body: some View {
        ZStack {
            windowBackground

            VStack(spacing: 14) {
                header

                HStack(alignment: .top, spacing: 18) {
                    managedSection
                    runningSidebar
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            .padding(.horizontal, 24)
            .padding(.top, 20)
            .padding(.bottom, 22)
        }
        .frame(
            minWidth: MainWindowLayoutMetrics.minWidth,
            idealWidth: MainWindowLayoutMetrics.idealWidth,
            minHeight: MainWindowLayoutMetrics.minHeight,
            idealHeight: MainWindowLayoutMetrics.idealHeight
        )
        .onAppear { appViewModel.refresh() }
        .alert("Error", isPresented: $appViewModel.showError) {
            Button("OK") {}
        } message: {
            Text(appViewModel.errorMessage)
        }
        .sheet(isPresented: $sponsorNudge.isPresented) {
            SupportPromptView(controller: sponsorNudge)
        }
        .sheet(isPresented: Binding(
            get: { appViewModel.sudoCommand != nil },
            set: { if !$0 { appViewModel.sudoCommand = nil } }
        )) {
            SudoCommandSheet(command: appViewModel.sudoCommand ?? "")
        }
    }

}
