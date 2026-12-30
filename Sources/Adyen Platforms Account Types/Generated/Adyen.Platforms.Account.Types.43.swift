import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCLegalArrangementCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil, legalArrangementCode: String? = nil) {
            self.checks = checks
            self.legalArrangementCode = legalArrangementCode
        }
    }
}
