import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Fund {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderBalanceResponse: Hashable, Sendable, JSON.Coded {
        @Named("balancePerAccount")
        public var balancePerAccount: [Adyen.Platforms.Fund.AccountDetailBalance]?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?
        @Named("totalBalance")
        public var totalBalance: Adyen.Platforms.Fund.DetailBalance?

        public init(
            balancePerAccount: [Adyen.Platforms.Fund.AccountDetailBalance]? = nil,
            invalidFields: [Adyen.Platforms.Fund.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil,
            totalBalance: Adyen.Platforms.Fund.DetailBalance? = nil
        ) {
            self.balancePerAccount = balancePerAccount
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.totalBalance = totalBalance
        }
    }
}
