import AppIntents
import Foundation
import OSLog

struct OpenAWSHeroIntent: OpenIntent {
    static var title: LocalizedStringResource = "Open AWS Hero in AWSary"
    static var description = IntentDescription("Opens a public AWS Hero profile in AWSary.")
    static var supportedModes: IntentModes { .foreground(.immediate) }

    @Parameter(title: "Hero")
    var target: AWSHeroEntity

    @MainActor
    func perform() async throws -> some IntentResult {
        Logger(subsystem: "pt.tig.awsary", category: "Spotlight").info("Opening hero from App Intent: \(target.id, privacy: .public)")
        AWSaryDeepLinkDispatcher.shared.open(target.deepLink)
        return .result(snippetIntent: AWSHeroSnippetIntent(hero: target))
    }
}
