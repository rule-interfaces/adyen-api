import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCShareholderCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?
        @Named("legalArrangementEntityCode")
        public var legalArrangementEntityCode: String?
        @Named("shareholderCode")
        public var shareholderCode: String?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil, legalArrangementCode: String? = nil, legalArrangementEntityCode: String? = nil, shareholderCode: String? = nil) {
            self.checks = checks
            self.legalArrangementCode = legalArrangementCode
            self.legalArrangementEntityCode = legalArrangementEntityCode
            self.shareholderCode = shareholderCode
        }
    }
}
