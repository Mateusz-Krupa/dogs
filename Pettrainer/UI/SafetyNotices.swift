import SwiftUI

/// What the app is and what it never replaces: one short statement of the
/// educational, non-veterinary scope of everything on screen. It lives here
/// instead of per-screen copy so About, a problem card, a training step and a
/// scent game all say the same thing in the same voice (spec: educational scope
/// visible where guidance is used).
///
/// The notice is presentation-only: no acknowledgment, no stored reading state,
/// no gate, no write and no network. Specific stop-and-refer content always
/// stays visible next to it — this line never replaces an urgent instruction.
struct SafetyNotice: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text("safety.noticeTitle")
                .font(.system(size: 10, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(Theme.muted)
                .textCase(.uppercase)
            Text("safety.notice")
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8)
            .strokeBorder(Theme.line, lineWidth: 1))
        .accessibilityIdentifier("safety-notice")
    }
}

/// The exercise-owned warning from content JSON (`safety.pl` / `safety.en`),
/// rendered before any instruction so a resumed or directly opened step always
/// carries it. The text is content, never a UI-side exercise-id branch: an
/// exercise without the field renders no card.
struct ExerciseSafetyCard: View {
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("session.safetyTitle")
                .font(.system(size: 10, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(Theme.brick)
                .textCase(.uppercase)
            Text(verbatim: text)
                .font(.system(size: 14))
                .foregroundStyle(Theme.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(stroke: Theme.brick.opacity(0.45))
        .accessibilityIdentifier("exercise-safety")
    }
}
