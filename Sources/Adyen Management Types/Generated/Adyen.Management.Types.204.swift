import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nonprofit: Hashable, Sendable, JSON.Coded {
        public var causes: [Adyen.Management.NonprofitCause]
        public var description: String
        public var goals: [String]
        public var locales: [String]
        @Named("logoUrl")
        public var logoUrl: String
        public var name: String
        public var regions: [String]
        @Named("termsAndConditionsUrl")
        public var termsAndConditionsUrl: String
        public var website: String
        public var id: String?

        public init(
            causes: [Adyen.Management.NonprofitCause],
            description: String,
            goals: [String],
            locales: [String],
            logoUrl: String,
            name: String,
            regions: [String],
            termsAndConditionsUrl: String,
            website: String,
            id: String? = nil
        ) {
            self.causes = causes
            self.description = description
            self.goals = goals
            self.locales = locales
            self.logoUrl = logoUrl
            self.name = name
            self.regions = regions
            self.termsAndConditionsUrl = termsAndConditionsUrl
            self.website = website
            self.id = id
        }
    }
}
