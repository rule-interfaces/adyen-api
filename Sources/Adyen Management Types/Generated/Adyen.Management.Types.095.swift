import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CartesBancairesInfo: Hashable, Sendable, JSON.Coded {
        public var siret: String
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(siret: String, transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil) {
            self.siret = siret
            self.transactionDescription = transactionDescription
        }
    }
}
