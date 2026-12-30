import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartesBancairesResponseInfo: Hashable, Sendable, JSON.Coded {
        public var siret: String?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo?

        public init(siret: String? = nil, transactionDescription: Adyen.Management.TransactionDescriptionResponseInfo? = nil) {
            self.siret = siret
            self.transactionDescription = transactionDescription
        }
    }
}
