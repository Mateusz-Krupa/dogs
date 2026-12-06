import SwiftUI

/// Privacy, data and support information the owner can read without a network
/// (audit 1). It renders configuration and String-Catalog copy only: it never
/// touches a repository, so opening it creates no position, no session and no
/// rep — the same write-free rule the guidance screens follow.
///
/// The external destinations come from `PublicConfig`; opening a link is always
/// the owner's own action, and neither `Link` nor the mail destination carries
/// any training data.
struct AboutView: View {
    private var config: PublicConfig { .approved }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("about.intro")
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.ink)

                // Scope first: what this app is not, before anything the owner
                // could act on (spec: educational scope visible where guidance
                // is used). About still writes and sends nothing.
                block("about.safetyTitle", "about.safetyBody")
                SafetyNotice()

                block("about.dataTitle", "about.dataBody")
                block("about.noneTitle", "about.noneBody")
                block("about.removeTitle", "about.removeBody")

                contactCard
            }
            .frame(maxWidth: Theme.contentWidth)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, Theme.gutter)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
        .background(Theme.ground)
        .navigationTitle(Text("about.title"))
        .navigationBarTitleDisplayMode(.inline)
    }

    /// One titled disclosure block on the shared card surface.
    private func block(_ titleKey: LocalizedStringKey, _ bodyKey: LocalizedStringKey) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(titleKey)
                .font(.system(size: 10, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(Theme.green)
                .textCase(.uppercase)
            Text(bodyKey)
                .font(.system(size: 14))
                .foregroundStyle(Theme.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(13)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    /// Publisher, mail and the public page in the language the owner reads.
    private var contactCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("about.contactTitle")
                .font(.system(size: 10, weight: .bold))
                .tracking(1.1)
                .foregroundStyle(Theme.green)
                .textCase(.uppercase)

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("about.publisherLabel")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.muted)
                Text(verbatim: config.publisher)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.ink)
            }

            Link(destination: config.mailToURL) {
                linkLabel(Text(verbatim: config.supportEmail))
            }
            .accessibilityIdentifier("about-mail-link")

            Link(destination: config.privacyURL(locale: ContentLocale.current)) {
                linkLabel(Text("about.policyLink"))
            }
            .accessibilityIdentifier("about-policy-link")

            Link(destination: config.supportURL) {
                linkLabel(Text("about.supportLink"))
            }
            .accessibilityIdentifier("about-support-link")

            Text("about.externalNote")
                .font(.system(size: 12))
                .foregroundStyle(Theme.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(13)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    /// One tap target for a destination: label, text, chevron — never a bare
    /// blue underline the thumb has to find outdoors.
    @ViewBuilder
    private func linkLabel(_ title: some View) -> some View {
        HStack(spacing: 8) {
            title
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Theme.green)
                .multilineTextAlignment(.leading)
            Spacer(minLength: 0)
            Image(systemName: "arrow.up.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(Theme.muted)
        }
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        .contentShape(Rectangle())
    }
}
