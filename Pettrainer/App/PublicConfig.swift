import Foundation

/// The approved public identity and destinations of this build (audit 1).
///
/// Deliberately a plain value type in the app layer, not `.env`, not a
/// credential file and not a String Catalog entry: the publisher name, support
/// address and canonical policy page are configuration, and the copy that
/// renders them is translated around them. Every URL here is the owner-approved
/// canonical page — a release build must never carry a placeholder, so the
/// literal is unwrapped once and `PublicConfigTests` pins the exact strings.
struct PublicConfig: Equatable {
    /// Owner-approved publisher/company name. Proper noun: never localised.
    /// R-6: the full confirmed identity, so the app names the same controller
    /// the public page will once the pending facts are verified.
    let publisher: String
    /// Owner-approved public support and privacy address.
    let supportEmail: String
    /// Canonical page root. Its anchors are the `privacyPl`/`privacyEn`/`support`
    /// values below and must match `site/index.html`.
    let siteURL: URL
    let privacyPlURL: URL
    let privacyEnURL: URL
    let supportURL: URL
    let mailToURL: URL

    /// The shipped configuration. Changing a value here is a public disclosure
    /// change, not a refactor: it goes through the owner and the page copy.
    static let approved = PublicConfig(
        publisher: "ChattyTech Solutions - Mateusz Krupa",
        supportEmail: "info@chatty-pal.com",
        siteURL: URL(string: "https://pettrainer.chatty-pal.com/")!,
        privacyPlURL: URL(string: "https://pettrainer.chatty-pal.com/#privacy-pl")!,
        privacyEnURL: URL(string: "https://pettrainer.chatty-pal.com/#privacy-en")!,
        supportURL: URL(string: "https://pettrainer.chatty-pal.com/#support")!,
        mailToURL: URL(string: "mailto:info@chatty-pal.com")!
    )

    /// The policy page in the language the owner is reading. The anchors exist
    /// per language on the static page, so Polish copy never lands on the
    /// English section and vice versa.
    func privacyURL(locale: String) -> URL {
        locale == "en" ? privacyEnURL : privacyPlURL
    }
}
