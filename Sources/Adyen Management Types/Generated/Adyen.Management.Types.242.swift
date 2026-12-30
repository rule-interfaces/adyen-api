import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDirectDebitResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("creditorId")
        public var creditorId: String?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(creditorId: String? = nil, transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil) {
            self.creditorId = creditorId
            self.transactionDescription = transactionDescription
        }
    }
}
