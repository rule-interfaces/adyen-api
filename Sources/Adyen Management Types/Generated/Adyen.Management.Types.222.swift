import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EFTDirectDebitCAResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil) {
            self.transactionDescription = transactionDescription
        }
    }
}
