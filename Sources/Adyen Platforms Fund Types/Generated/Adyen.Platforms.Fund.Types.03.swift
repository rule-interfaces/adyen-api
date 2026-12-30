import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderTransactionListResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountTransactionLists")
        public var accountTransactionLists: [Adyen.Platforms.Fund.AccountTransactionList]?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            accountTransactionLists: [Adyen.Platforms.Fund.AccountTransactionList]? = nil,
            invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.accountTransactionLists = accountTransactionLists
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}
