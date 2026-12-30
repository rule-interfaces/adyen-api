public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil) {
            self.checks = checks
        }
    }
}
