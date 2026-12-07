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
    var compact = false

    var body: some View {
        Group {
            if compact {
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    Image(systemName: "info.circle")
                        .font(.system(size: 11, weight: .semibold))
                        .accessibilityHidden(true)
                    Text("safety.noticeCompact")
                        .font(.system(size: 11.5))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .foregroundStyle(Theme.muted)
            } else {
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
            }
        }
        .padding(.horizontal, compact ? 4 : 10)
        .padding(.vertical, compact ? 3 : 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(compact ? Color.clear : Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: compact ? 4 : 8))
        .overlay {
            if !compact {
                RoundedRectangle(cornerRadius: 8).strokeBorder(Theme.line, lineWidth: 1)
            }
        }
        .accessibilityIdentifier("safety-notice")
    }
}

/// The exercise-owned warning from content JSON (`safety.pl` / `safety.en`),
/// rendered before any instruction so a resumed or directly opened step always
/// carries it. The text is content, never a UI-side exercise-id branch: an
/// exercise without the field renders no card.
struct ExerciseSafetyCard: View {
    let text: String
    var details: String? = nil
    @State private var detailsExpanded = false

    private var disclosureValue: Text {
        detailsExpanded ? Text("session.safetyDetailsExpanded")
                        : Text("session.safetyDetailsCollapsed")
    }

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
                .accessibilityIdentifier("exercise-safety-summary")
            if let details {
                Button {
                    withAnimation(.easeInOut(duration: 0.15)) {
                        detailsExpanded.toggle()
                    }
                } label: {
                    HStack(spacing: 8) {
                        Text("session.safetyDetails")
                            .font(.system(size: 14, weight: .semibold))
                        Spacer(minLength: 0)
                        Image(systemName: detailsExpanded ? "minus.circle" : "plus.circle")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    .foregroundStyle(Theme.brick)
                    .frame(minHeight: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("session.safetyDetails"))
                .accessibilityValue(disclosureValue)
                .accessibilityIdentifier("exercise-safety-details-toggle")
                if detailsExpanded {
                    Text(verbatim: details)
                        .font(.system(size: 14))
                        .foregroundStyle(Theme.ink)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityIdentifier("exercise-safety-details")
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(stroke: Theme.brick.opacity(0.45))
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("exercise-safety")
    }
}
