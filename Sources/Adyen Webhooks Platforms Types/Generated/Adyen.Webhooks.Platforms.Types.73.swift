import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCUltimateParentCompanyCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]?
        @Named("ultimateParentCompanyCode")
        public var ultimateParentCompanyCode: String?

        public init(checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]? = nil, ultimateParentCompanyCode: String? = nil) {
            self.checks = checks
            self.ultimateParentCompanyCode = ultimateParentCompanyCode
        }
    }
}
