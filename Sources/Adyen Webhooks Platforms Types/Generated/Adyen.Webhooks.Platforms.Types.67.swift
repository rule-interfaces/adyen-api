public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]?

        public init(checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]? = nil) {
            self.checks = checks
        }
    }
}
