import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCSignatoryCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Platforms.Account.KYCCheckStatusData]?
        @Named("signatoryCode")
        public var signatoryCode: String?

        public init(checks: [Adyen.Platforms.Account.KYCCheckStatusData]? = nil, signatoryCode: String? = nil) {
            self.checks = checks
            self.signatoryCode = signatoryCode
        }
    }
}
