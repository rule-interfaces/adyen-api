import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountHolderStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("accountHolderStatus")
        public var accountHolderStatus: Adyen.Platforms.Account.AccountHolderStatus?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            accountHolderCode: String? = nil,
            accountHolderStatus: Adyen.Platforms.Account.AccountHolderStatus? = nil,
            invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.accountHolderStatus = accountHolderStatus
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
