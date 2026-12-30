import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayByBankPlaidInfo: Hashable, Sendable, JSON.Coded {
        public var logo: String?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(logo: String? = nil, transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil) {
            self.logo = logo
            self.transactionDescription = transactionDescription
        }
    }
}
