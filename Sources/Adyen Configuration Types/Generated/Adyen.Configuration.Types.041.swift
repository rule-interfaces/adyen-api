import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorisedCardUsers: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityIds")
        public var legalEntityIds: [String]?

        public init(legalEntityIds: [String]? = nil) {
            self.legalEntityIds = legalEntityIds
        }
    }
}
