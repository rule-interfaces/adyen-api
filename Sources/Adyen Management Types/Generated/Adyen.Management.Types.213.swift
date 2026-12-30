import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BcmcResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("enableBcmcMobile")
        public var enableBcmcMobile: Bool?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(enableBcmcMobile: Bool? = nil, transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil) {
            self.enableBcmcMobile = enableBcmcMobile
            self.transactionDescription = transactionDescription
        }
    }
}
