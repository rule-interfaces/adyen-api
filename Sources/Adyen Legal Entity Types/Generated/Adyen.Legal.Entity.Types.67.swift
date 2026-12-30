import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberAndBicAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        public let type: Adyen.Legal.Entity.NumberAndBicAccountIdentification.TypeValue
        @Named("additionalBankIdentification")
        public var additionalBankIdentification: Adyen.Legal.Entity.AdditionalBankIdentification?

        public init(accountNumber: String, bic: String, additionalBankIdentification: Adyen.Legal.Entity.AdditionalBankIdentification? = nil) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.additionalBankIdentification = additionalBankIdentification
            self.type = .numberAndBic
        }

        private init(
            accountNumber: String,
            bic: String,
            type: Adyen.Legal.Entity.NumberAndBicAccountIdentification.TypeValue,
            additionalBankIdentification: Adyen.Legal.Entity.AdditionalBankIdentification?
        ) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
            self.additionalBankIdentification = additionalBankIdentification
        }
    }
}

extension Adyen.Legal.Entity.NumberAndBicAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Legal.Entity.NumberAndBicAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberAndBic
    }
}
