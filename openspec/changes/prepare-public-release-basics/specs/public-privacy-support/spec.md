## ADDED Requirements

### Requirement: Native privacy and support access

The app SHALL expose an accessible, localized About entry from the catalogue and storage-recovery shell, separate from the language-only menu. About SHALL display approved contact information, a short local-storage explanation and user-initiated links to the canonical public privacy/support page. Merely reading About SHALL NOT require connectivity, upload data or mutate training state.

#### Scenario: Read About offline in either language
- **WHEN** the owner opens About in Polish or English without connectivity
- **THEN** the local explanation and contact details remain readable, links are clearly external, and returning preserves existing raw reps, pending choices, position, mastery and participation state.

#### Scenario: Storage cannot open
- **WHEN** the root shell displays storage recovery
- **THEN** About/contact remains accessible without opening, clearing or resetting the training database.

#### Scenario: Open an external destination
- **WHEN** the owner explicitly opens policy/support or composes an email
- **THEN** the approved browser/mail destination is used without attaching training data or introducing a network requirement for core training.

### Requirement: Accurate bilingual public page

The public page SHALL provide complete Polish and English privacy/support information, readable at phone width and accessible without authentication. It SHALL identify the owner-approved publisher/contact and effective date; describe actual local app data, retention/removal, backup limitations, external links, voluntary support email and hosting/email-provider processing; and distinguish app collection from OS-managed services and website request metadata. Data-removal wording SHALL explicitly distinguish Delete App (Usuń aplikację) from Offload App (Odinstaluj aplikację), which preserves local documents/data, while retaining the system-backup caveat. Authored assets SHALL NOT add tracking, analytics, remote fonts, contact forms or automatic training-data transfers.

#### Scenario: Review both languages
- **WHEN** the public page is reviewed in Polish and English
- **THEN** both versions convey the same disclosures and usable contact route, without fabricated addresses, provider practices, guarantees, endorsements or unapproved personal information.

#### Scenario: Publish and wire real links
- **WHEN** a release candidate is accepted after the owner separately authorizes page publication
- **THEN** its configured privacy/support HTTPS destinations are reachable without login, match the approved page/contact and contain no placeholder values; site publication and app submission are reported as distinct actions.

#### Scenario: Understand removal versus offloading
- **WHEN** the owner reads either language's storage/deletion section
- **THEN** it identifies Delete App as the way to remove the app and its local data, explains that Offload App keeps documents/data, and does not imply that deleting local data also removes system backups.
