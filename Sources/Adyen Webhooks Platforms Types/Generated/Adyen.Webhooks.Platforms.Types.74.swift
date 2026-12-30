import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCCheckSummary: Hashable, Sendable, JSON.Coded {
        @Named("kycCheckCode")
        public var kycCheckCode: Int32?
        @Named("kycCheckDescription")
        public var kycCheckDescription: String?

        public init(kycCheckCode: Int32? = nil, kycCheckDescription: String? = nil) {
            self.kycCheckCode = kycCheckCode
            self.kycCheckDescription = kycCheckDescription
        }
    }
}
