import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCLegalArrangementCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]?
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?

        public init(checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]? = nil, legalArrangementCode: String? = nil) {
            self.checks = checks
            self.legalArrangementCode = legalArrangementCode
        }
    }
}
