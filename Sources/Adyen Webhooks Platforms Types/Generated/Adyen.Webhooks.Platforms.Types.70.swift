import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCPayoutMethodCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?

        public init(checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]? = nil, payoutMethodCode: String? = nil) {
            self.checks = checks
            self.payoutMethodCode = payoutMethodCode
        }
    }
}
