import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCSignatoryCheckResult: Hashable, Sendable, JSON.Coded {
        public var checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]?
        @Named("signatoryCode")
        public var signatoryCode: String?

        public init(checks: [Adyen.Webhooks.Platforms.KYCCheckStatusData]? = nil, signatoryCode: String? = nil) {
            self.checks = checks
            self.signatoryCode = signatoryCode
        }
    }
}
