import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCPayoutMethodCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil, payoutMethodCode: String? = nil) {
            self.checks = checks
            self.payoutMethodCode = payoutMethodCode
        }
    }
}
