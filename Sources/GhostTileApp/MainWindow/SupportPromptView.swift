import SwiftUI

struct SupportPromptView: View {
    @ObservedObject var controller: SponsorNudgeController

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(.pink)

            Text("Enjoying GhostTile?")
                .font(.system(size: 18, weight: .bold))

            Text(
                "If GhostTile is useful to you, a star on GitHub helps others find it, or sponsoring supports ongoing macOS compatibility work."
            )
            .font(.system(size: 13))
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .lineSpacing(2)
            .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 12) {
                Button {
                    controller.openRepository()
                } label: {
                    Label("Star on GitHub", systemImage: "star.fill")
                }
                .buttonStyle(.borderedProminent)
                .keyboardShortcut(.defaultAction)

                Button {
                    controller.openSponsorsPage()
                } label: {
                    Label("Sponsor", systemImage: "heart.fill")
                }
            }
            .padding(.top, 4)

            HStack(spacing: 16) {
                Button("Not Now") { controller.remindLater() }
                    .keyboardShortcut(.cancelAction)
                Button("Don't Ask Again") { controller.stopPrompting() }
            }
            .buttonStyle(.plain)
            .font(.system(size: 11))
            .foregroundStyle(.tertiary)
        }
        .padding(28)
        .frame(width: 340)
    }
}
