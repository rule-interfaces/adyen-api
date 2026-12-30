import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebitAccountHolderResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]?
        @Named("merchantReferences")
        public var merchantReferences: [String]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            accountHolderCode: String? = nil,
            bankAccountUuid: String? = nil,
            invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]? = nil,
            merchantReferences: [String]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuid = bankAccountUuid
            self.invalidFields = invalidFields
            self.merchantReferences = merchantReferences
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
