import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCUltimateParentCompanyCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?
        @Named("ultimateParentCompanyCode")
        public var ultimateParentCompanyCode: String?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil, ultimateParentCompanyCode: String? = nil) {
            self.checks = checks
            self.ultimateParentCompanyCode = ultimateParentCompanyCode
        }
    }
}
