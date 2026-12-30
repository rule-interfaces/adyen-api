import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigratedShareholders: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityCode")
        public var legalEntityCode: String?
        @Named("shareholderCode")
        public var shareholderCode: String?

        public init(legalEntityCode: String? = nil, shareholderCode: String? = nil) {
            self.legalEntityCode = legalEntityCode
            self.shareholderCode = shareholderCode
        }
    }
}
