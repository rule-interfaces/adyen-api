import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberAndBicAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        @Named("additionalBankIdentification")
        public var additionalBankIdentification: Adyen.Capital.AdditionalBankIdentification?

        public init(type: String, accountNumber: String, bic: String, additionalBankIdentification: Adyen.Capital.AdditionalBankIdentification? = nil) {
            self.type = type
            self.accountNumber = accountNumber
            self.bic = bic
            self.additionalBankIdentification = additionalBankIdentification
        }
    }
}
