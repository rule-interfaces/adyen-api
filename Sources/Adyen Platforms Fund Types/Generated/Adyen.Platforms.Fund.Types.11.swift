import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFundsResponse: Hashable, Sendable, JSON.Coded {
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]? = nil, merchantReference: String? = nil, pspReference: String? = nil, resultCode: String? = nil) {
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
