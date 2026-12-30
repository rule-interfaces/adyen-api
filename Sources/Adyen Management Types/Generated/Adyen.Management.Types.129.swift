import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericPmWithTdiUpdateInfo: Hashable, Sendable, JSON.Coded {
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil) {
            self.transactionDescription = transactionDescription
        }
    }
}
