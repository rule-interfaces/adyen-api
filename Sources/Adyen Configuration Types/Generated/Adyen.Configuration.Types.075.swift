import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberAndBicAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        public let type: Adyen.Configuration.NumberAndBicAccountIdentification.TypeValue
        @Named("additionalBankIdentification")
        public var additionalBankIdentification: Adyen.Configuration.AdditionalBankIdentification?

        public init(accountNumber: String, bic: String, additionalBankIdentification: Adyen.Configuration.AdditionalBankIdentification? = nil) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.additionalBankIdentification = additionalBankIdentification
            self.type = .numberAndBic
        }

        private init(
            accountNumber: String,
            bic: String,
            type: Adyen.Configuration.NumberAndBicAccountIdentification.TypeValue,
            additionalBankIdentification: Adyen.Configuration.AdditionalBankIdentification?
        ) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
            self.additionalBankIdentification = additionalBankIdentification
        }
    }
}

extension Adyen.Configuration.NumberAndBicAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.NumberAndBicAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberAndBic
    }
}
