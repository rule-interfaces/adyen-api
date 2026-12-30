import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalArrangementRequest: Hashable, Sendable, JSON.Coded {
        @Named("legalArrangementCode")
        public var legalArrangementCode: String
        @Named("legalArrangementEntityCodes")
        public var legalArrangementEntityCodes: [String]?

        public init(legalArrangementCode: String, legalArrangementEntityCodes: [String]? = nil) {
            self.legalArrangementCode = legalArrangementCode
            self.legalArrangementEntityCodes = legalArrangementEntityCodes
        }
    }
}
