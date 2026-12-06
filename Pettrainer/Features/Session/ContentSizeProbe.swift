import SwiftUI

/// Reads the trait collection the running process actually resolved and shows it
/// as plain text, so a UI test can prove which content size it is really training
/// at. The session screen renders this only when the launcher sets
/// `PETTRAINER_TEST_CONTENT_SIZE=1`; an owner never sees it.
struct ContentSizeProbeView: UIViewRepresentable {
    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.font = .systemFont(ofSize: 9)
        label.textColor = .secondaryLabel
        label.isAccessibilityElement = true
        label.accessibilityIdentifier = "content-size-probe"
        return label
    }

    func updateUIView(_ label: UILabel, context: Context) {
        label.text = "content-size " + label.traitCollection.preferredContentSizeCategory.rawValue
        label.accessibilityLabel = label.text
    }
}
