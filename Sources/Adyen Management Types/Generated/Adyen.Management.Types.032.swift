import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Localization: Hashable, Sendable, JSON.Coded {
        public var language: String?
        @Named("secondaryLanguage")
        public var secondaryLanguage: String?
        public var timezone: String?

        public init(language: String? = nil, secondaryLanguage: String? = nil, timezone: String? = nil) {
            self.language = language
            self.secondaryLanguage = secondaryLanguage
            self.timezone = timezone
        }
    }
}
